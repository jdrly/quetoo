/*
 * Copyright(c) 1997-2001 id Software, Inc.
 * Copyright(c) 2002 The Quakeforge Project.
 * Copyright(c) 2006 Quetoo.
 *
 * This program is free software; you can redistribute it and/or
 * modify it under the terms of the GNU General Public License
 * as published by the Free Software Foundation; either version 2
 * of the License, or (at your option) any later version.
 *
 * This program is distributed in the hope that it will be useful,
 * but WITHOUT ANY WARRANTY; without even the implied warranty of
 * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.
 *
 * See the GNU General Public License for more details.
 *
 * You should have received a copy of the GNU General Public License
 * along with this program; if not, write to the Free Software
 * Foundation, Inc., 59 Temple Place - Suite 330, Boston, MA 02111-1307, USA.
 */

#include "tests.h"

#if !defined(_WIN32)
  #include <signal.h>
  #include <sys/resource.h>
#endif

#include "common/installer.c"

Quetoo quetoo;

Cvar *buildNumber;
Cvar *version;

/**
 * @brief Setup fixture.
 */
void setup(void) {

  Mem_Init();
  memset(&module, 0, sizeof(module));
}

/**
 * @brief Teardown fixture.
 */
void teardown(void) {

  Installer_ClearManifests();

  if (module.condition) {
    SDL_DestroyCondition(module.condition);
    module.condition = NULL;
  }

  if (module.mutex) {
    SDL_DestroyMutex(module.mutex);
    module.mutex = NULL;
  }

  Mem_Shutdown();
}

/**
 * @return The object that `json` parses to, which the caller releases.
 */
static ident Test_ParseJSON(const char *json) {

  Data *data = $$(Data, dataWithConstMemory, (ident) json, strlen(json));
  JSONContext *context = $(alloc(JSONContext), init);

  ident object = $(context, objectFromData, data, 0);

  release(context);
  release(data);

  ck_assert_ptr_nonnull(object);
  return object;
}

/**
 * @return The tag of `release`, from the GitHub Releases API.
 */
static const char *Test_Tag(const Dictionary *release) {

  ck_assert_ptr_nonnull(release);

  const String *tag = $(release, objectForKeyPath, "tag_name");
  return tag->chars;
}

/**
 * @brief A listing of releases, newest first, as the GitHub Releases API returns it: the snapshot,
 * then each version's Quetoo and Aces releases, with an Aces draft and an Aces prerelease ahead.
 */
static const char *releases =
  "["
  "  { \"tag_name\": \"latest\", \"draft\": false, \"prerelease\": true },"
  "  { \"tag_name\": \"aces-v1.0.12\", \"draft\": true, \"prerelease\": false },"
  "  { \"tag_name\": \"aces-v1.0.11\", \"draft\": false, \"prerelease\": true },"
  "  { \"tag_name\": \"v1.0.11\", \"draft\": false, \"prerelease\": false },"
  "  { \"tag_name\": \"aces-v1.0.9\", \"draft\": false, \"prerelease\": false },"
  "  { \"tag_name\": \"aces-v1.0.10\", \"draft\": false, \"prerelease\": false },"
  "  { \"tag_name\": \"v1.0.10\", \"draft\": false, \"prerelease\": false }"
  "]";

START_TEST(check_Installer_CompareVersions) {

  ck_assert_int_gt(Installer_CompareVersions("1.0.10", "1.0.9", ""), 0);
  ck_assert_int_gt(Installer_CompareVersions("1.0.91", "1.0.9", ""), 0);
  ck_assert_int_lt(Installer_CompareVersions("1.0.9", "1.0.91", ""), 0);

  ck_assert_int_eq(Installer_CompareVersions("v1.0.9", "1.0.9", ""), 0);
  ck_assert_int_eq(Installer_CompareVersions("1.0.9", "v1.0.9", ""), 0);

  ck_assert_int_gt(Installer_CompareVersions("v1.1", "1.0.150", ""), 0);
  ck_assert_int_lt(Installer_CompareVersions("", "1.0.0", ""), 0);

  // a build that git describe names is past its release, and before the next
  ck_assert_int_gt(Installer_CompareVersions("v1.0.156-79-g97f5c743a", "v1.0.156", ""), 0);
  ck_assert_int_lt(Installer_CompareVersions("v1.0.156-79-g97f5c743a", "v1.0.157", ""), 0);
  ck_assert_int_lt(Installer_CompareVersions("v1.0.156-2-gabcdef0", "v1.0.156-79-g97f5c743a", ""), 0);

  // the product's prefix, on either side
  ck_assert_int_eq(Installer_CompareVersions("aces-v0.1.2", "0.1.2", "aces-"), 0);
  ck_assert_int_gt(Installer_CompareVersions("aces-v0.1.2-242-gd52aed7a4", "v0.1.2", "aces-"), 0);

} END_TEST

/**
 * @brief The versions out there: a build's own, as configure and CI name it with `git describe`
 * and release.yml with the tag's bare number, against the releases that it may be offered.
 */
START_TEST(check_Installer_IsUpdate) {

  // Quetoo's snapshot, past the release that it was built after
  ck_assert(!Installer_IsUpdate("v1.0.156", "v1.0.156-79-g97f5c743a", ""));
  ck_assert(Installer_IsUpdate("v1.0.157", "v1.0.156-79-g97f5c743a", ""));

  // Quetoo's snapshot as it was named from aces-v0.1.2 until --match: another product's tag
  ck_assert(!Installer_IsUpdate("v1.0.156", "aces-v0.1.2-79-g97f5c743a", ""));
  ck_assert(!Installer_IsUpdate("v1.0.157", "aces-v0.1.2-79-g97f5c743a", ""));

  // a Quetoo release
  ck_assert(!Installer_IsUpdate("v1.0.156", "1.0.156", ""));
  ck_assert(Installer_IsUpdate("v1.0.157", "1.0.156", ""));

  // an Aces build of CI's, against a release's tag, with its prefix and without it
  ck_assert(!Installer_IsUpdate("aces-v0.1.2", "aces-v0.1.2-242-gd52aed7a4", "aces-"));
  ck_assert(!Installer_IsUpdate("v0.1.2", "aces-v0.1.2-242-gd52aed7a4", "aces-"));
  ck_assert(Installer_IsUpdate("aces-v0.1.3", "aces-v0.1.2-242-gd52aed7a4", "aces-"));
  ck_assert(Installer_IsUpdate("v0.1.3", "aces-v0.1.2-242-gd52aed7a4", "aces-"));

  // an Aces release, as release.yml builds it
  ck_assert(!Installer_IsUpdate("aces-v0.1.2", "0.1.2", "aces-"));
  ck_assert(!Installer_IsUpdate("v0.1.2", "0.1.2", "aces-"));
  ck_assert(Installer_IsUpdate("aces-v0.1.3", "0.1.2", "aces-"));

  // a bare hash, as a build with no tag to describe has, names no release, and is offered none
  ck_assert(!Installer_IsUpdate("v0.1.3", "d52aed7a4", "aces-"));
  ck_assert(!Installer_IsUpdate("v1.0.157", "97f5c743a", ""));
  ck_assert(!Installer_IsUpdate("v1.0.157", "52aed7a4", ""));
  ck_assert(!Installer_IsUpdate("v1.0.157", "", ""));

} END_TEST

START_TEST(check_Installer_NewestRelease) {

  Array *array = Test_ParseJSON(releases);

  const Dictionary *aces = Installer_NewestRelease(array, "aces-");
  ck_assert_str_eq("aces-v1.0.10", Test_Tag(aces));

  const Dictionary *quetoo = Installer_NewestRelease(array, "v");
  ck_assert_str_eq("v1.0.11", Test_Tag(quetoo));

  ck_assert_ptr_null(Installer_NewestRelease(array, "other-"));

  release(array);

} END_TEST

START_TEST(check_Installer_NewestRelease_none) {

  Array *array = Test_ParseJSON("[]");

  ck_assert_ptr_null(Installer_NewestRelease(array, "aces-"));

  release(array);

  array = Test_ParseJSON("[ { \"tag_name\": \"aces-v1.0.0\", \"draft\": true } ]");

  ck_assert_ptr_null(Installer_NewestRelease(array, "aces-"));

  release(array);

} END_TEST

/**
 * @brief The product's installer reads the product's releases and data, and Quetoo's reads exactly
 * what it read before it had a product.
 */
START_TEST(check_Installer_product) {

  ck_assert_uint_ge(lengthof(installerGames), 1);

  char archives[MAX_STRING_CHARS] = "";
  for (size_t i = 0; i < lengthof(installerArchives); i++) {
    Str_Append(archives, i ? " " : "", sizeof(archives));
    Str_Append(archives, installerArchives[i], sizeof(archives));
  }

  if (!Str_Compare(PRODUCT, "quetoo")) {

    ck_assert_uint_eq(lengthof(installerGames), 2);
    ck_assert_str_eq(DEFAULT_GAME, installerGames[0]);
    ck_assert_str_eq("ctf", installerGames[1]);

    ck_assert_str_eq("", PRODUCT_RELEASE_PREFIX);
    ck_assert_str_eq("https://api.github.com/repos/jdolan/quetoo/releases/latest",
                     INSTALLER_RELEASES_URL "/latest");
    ck_assert_str_eq("https://quetoo-data.s3.amazonaws.com", INSTALLER_DATA_URL);
    ck_assert_str_eq("https://api.github.com/repos/jdolan/quetoo-data/releases/latest",
                     INSTALLER_DATA_RELEASE_URL);
    ck_assert_str_eq("quetoo-data.zip", archives);

  } else if (!Str_Compare(PRODUCT, "aces")) {

    ck_assert_uint_eq(lengthof(installerGames), 1);
    ck_assert_str_eq("aces", installerGames[0]);

    ck_assert_str_eq("aces-", PRODUCT_RELEASE_PREFIX);
    ck_assert_str_eq("https://api.github.com/repos/jdolan/quetoo/releases?per_page=100",
                     INSTALLER_RELEASES_LIST_URL);
    ck_assert_str_eq("https://wickedoldgames-aces-data.s3.amazonaws.com", INSTALLER_DATA_URL);
    ck_assert_str_eq("https://api.github.com/repos/jdolan/aces-data/releases/latest",
                     INSTALLER_DATA_RELEASE_URL);
    ck_assert_str_eq("aces-data-maps.zip aces-data.zip", archives);

  } else {
    ck_abort_msg("Unknown product %s", PRODUCT);
  }

} END_TEST

typedef struct {
  int32_t statuses[4];
  size_t count;
  size_t attempts;
  bool cancelOnAttempt;
  const char *body;
} TestGetContext;

static int32_t Test_FakeGet(const char *url, Data **data, void *context) {

  TestGetContext *ctx = context;
  const size_t index = ctx->attempts < ctx->count ? ctx->attempts : ctx->count - 1;
  ctx->attempts++;

  if (ctx->cancelOnAttempt) {
    SDL_LockMutex(module.mutex);
    module.status.state = INSTALLER_CANCELLED;
    SDL_BroadcastCondition(module.condition);
    SDL_UnlockMutex(module.mutex);
  }

  const int32_t status = ctx->statuses[index];
  if (status == 200 && ctx->body) {
    *data = $$(Data, dataWithConstMemory, (ident) ctx->body, strlen(ctx->body));
  }

  return status;
}

typedef struct {
  uint32_t delayMs;
  InstallerState nextState;
} TestSignalContext;

static int Test_SignalStateThread(void *data) {

  const TestSignalContext *ctx = data;
  SDL_Delay(ctx->delayMs);

  SDL_LockMutex(module.mutex);
  module.status.state = ctx->nextState;
  SDL_BroadcastCondition(module.condition);
  SDL_UnlockMutex(module.mutex);

  return 0;
}

static HashTable *Test_ReadManifestFile(const char *path) {

  FILE *file = fopen(path, "rb");
  if (!file) {
    return NULL;
  }

  fseek(file, 0, SEEK_END);
  const long length = ftell(file);
  fseek(file, 0, SEEK_SET);

  HashTable *manifest = NULL;
  if (length > 0) {
    char *buf = Mem_Malloc((size_t) length);
    if (fread(buf, 1, (size_t) length, file) == (size_t) length) {
      manifest = Manifest_Parse(buf, (size_t) length);
    }
    Mem_Free(buf);
  }

  fclose(file);
  return manifest;
}

static void Test_InitSyncPrimitives(InstallerState state) {

  module.mutex = SDL_CreateMutex();
  ck_assert_ptr_nonnull(module.mutex);

  module.condition = SDL_CreateCondition();
  ck_assert_ptr_nonnull(module.condition);

  module.status.state = state;
}

START_TEST(check_Installer_IsRetryableStatus) {

  ck_assert(Installer_IsRetryableStatus(0));
  ck_assert(Installer_IsRetryableStatus(429));
  ck_assert(Installer_IsRetryableStatus(500));
  ck_assert(Installer_IsRetryableStatus(502));
  ck_assert(Installer_IsRetryableStatus(503));
  ck_assert(Installer_IsRetryableStatus(504));
  ck_assert(Installer_IsRetryableStatus(599));

  ck_assert(!Installer_IsRetryableStatus(200));
  ck_assert(!Installer_IsRetryableStatus(206));
  ck_assert(!Installer_IsRetryableStatus(301));
  ck_assert(!Installer_IsRetryableStatus(400));
  ck_assert(!Installer_IsRetryableStatus(401));
  ck_assert(!Installer_IsRetryableStatus(403));
  ck_assert(!Installer_IsRetryableStatus(404));
  ck_assert(!Installer_IsRetryableStatus(410));
  ck_assert(!Installer_IsRetryableStatus(600));
  ck_assert(!Installer_IsRetryableStatus(-1));

} END_TEST

START_TEST(check_Installer_GetWithRetry_recovers) {

  Test_InitSyncPrimitives(INSTALLER_DOWNLOADING_DATA);

  TestGetContext ctx = {
    .statuses = { 0, 503, 200 },
    .count = 3,
    .body = "ok",
  };

  Data *data = NULL;
  const int32_t status = Installer_GetWithRetry("https://example.test/file", Test_FakeGet, &ctx, &data);

  ck_assert_int_eq(status, 200);
  ck_assert_uint_eq(ctx.attempts, 3);
  ck_assert_ptr_nonnull(data);
  ck_assert_uint_eq(data->length, 2);
  ck_assert_int_eq(memcmp(data->bytes, "ok", 2), 0);

  release(data);

  TestGetContext failCtx = {
    .statuses = { 0, 429, 500 },
    .count = 3,
  };

  data = NULL;
  const int32_t failStatus = Installer_GetWithRetry("https://example.test/fail", Test_FakeGet, &failCtx, &data);

  ck_assert_int_eq(failStatus, 500);
  ck_assert_uint_eq(failCtx.attempts, 3);
  ck_assert_ptr_null(data);

} END_TEST

START_TEST(check_Installer_GetWithRetry_permanent) {

  Test_InitSyncPrimitives(INSTALLER_DOWNLOADING_DATA);

  const int32_t permanent[] = { 400, 403, 404 };
  for (size_t i = 0; i < lengthof(permanent); i++) {
    TestGetContext ctx = {
      .statuses = { permanent[i] },
      .count = 1,
    };

    Data *data = NULL;
    const int32_t status = Installer_GetWithRetry("https://example.test/missing", Test_FakeGet, &ctx, &data);

    ck_assert_int_eq(status, permanent[i]);
    ck_assert_uint_eq(ctx.attempts, 1);
    ck_assert_ptr_null(data);
  }

} END_TEST

START_TEST(check_Installer_GetWithRetry_cancelled) {

  Test_InitSyncPrimitives(INSTALLER_DOWNLOADING_DATA);

  // Cancelled during first attempt: does not sleep or retry
  Data *data = NULL;
  TestGetContext midCtx = {
    .statuses = { 0, 200 },
    .count = 2,
    .cancelOnAttempt = true,
    .body = "ok",
  };
  const uint64_t t0 = SDL_GetTicks();
  ck_assert_int_eq(Installer_GetWithRetry("https://example.test/mid", Test_FakeGet, &midCtx, &data), 0);
  ck_assert_uint_eq(midCtx.attempts, 1);
  ck_assert_ptr_null(data);
  ck_assert_uint_lt(SDL_GetTicks() - t0, 200);

  // Waiting in backoff wakes immediately on INSTALLER_CANCELLED
  module.status.state = INSTALLER_DOWNLOADING_DATA;
  TestSignalContext cancelSig = { .delayMs = 20, .nextState = INSTALLER_CANCELLED };
  SDL_Thread *thread = SDL_CreateThread(Test_SignalStateThread, "cancel", &cancelSig);
  ck_assert_ptr_nonnull(thread);

  const uint64_t t1 = SDL_GetTicks();
  ck_assert(!Installer_WaitRetry(5000));
  ck_assert_uint_lt(SDL_GetTicks() - t1, 1000);
  SDL_WaitThread(thread, NULL);

  // Waiting in backoff wakes immediately on INSTALLER_ERROR from another worker
  module.status.state = INSTALLER_DOWNLOADING_DATA;
  TestSignalContext errSig = { .delayMs = 20, .nextState = INSTALLER_ERROR };
  thread = SDL_CreateThread(Test_SignalStateThread, "error", &errSig);
  ck_assert_ptr_nonnull(thread);

  const uint64_t t2 = SDL_GetTicks();
  ck_assert(!Installer_WaitRetry(5000));
  ck_assert_uint_lt(SDL_GetTicks() - t2, 1000);
  SDL_WaitThread(thread, NULL);

} END_TEST

START_TEST(check_Installer_CommitPartial) {

  char *cwd = SDL_GetCurrentDirectory();
  char dataDir[MAX_OS_PATH];
  Str_Format(dataDir, sizeof(dataDir), "%stest-home/installer-partial", cwd ? cwd : "./");
  SDL_free(cwd);

  Installer_RemoveTree(dataDir);

  char gameDir[MAX_OS_PATH];
  Str_Format(gameDir, sizeof(gameDir), "%s/default", dataDir);
  ck_assert(SDL_CreateDirectory(gameDir));

  // Create a stale file on disk to verify partial commit does NOT prune it
  char stalePath[MAX_OS_PATH];
  Str_Format(stalePath, sizeof(stalePath), "%s/stale.txt", gameDir);
  FILE *staleFile = fopen(stalePath, "wb");
  ck_assert_ptr_nonnull(staleFile);
  fputs("old", staleFile);
  fclose(staleFile);

  static const char localText[] =
    "aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa 100 unchanged.txt\n"
    "bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb 200 updated_done.txt\n"
    "cccccccccccccccccccccccccccccccc 300 updated_pending.txt\n"
    "dddddddddddddddddddddddddddddddd 400 stale.txt\n";

  static const char remoteText[] =
    "aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa 100 unchanged.txt\n"
    "22222222222222222222222222222222 250 updated_done.txt\n"
    "33333333333333333333333333333333 350 updated_pending.txt\n"
    "44444444444444444444444444444444 500 new_done.txt\n"
    "55555555555555555555555555555555 600 new_pending.txt\n"
    "66666666666666666666666666666666 700 new_inflight.txt\n";

  HashTable *local = Manifest_Parse(localText, sizeof(localText) - 1);
  HashTable *remote = Manifest_Parse(remoteText, sizeof(remoteText) - 1);

  $(remote, enumerate, Installer_MarkPending, NULL);
  $(local, enumerate, Installer_MarkStale, NULL);

  InstallerCompare initial = { .local = local };
  $(remote, enumerate, Installer_CompareEntry, &initial);
  ck_assert_int_eq(initial.filesTotal, 5);

  // Simulate partial completion: two files downloaded, one in-flight, two still pending
  ((ManifestEntry *) $(remote, get, (ident) "updated_done.txt"))->status = ENTRY_CURRENT;
  ((ManifestEntry *) $(remote, get, (ident) "new_done.txt"))->status = ENTRY_CURRENT;
  ((ManifestEntry *) $(remote, get, (ident) "new_inflight.txt"))->status = ENTRY_DOWNLOADING;

  module.localManifest = local;
  module.remoteManifest = remote;

  Installer_CommitPartialToDir(dataDir, "default");

  ck_assert_ptr_null(module.localManifest);
  ck_assert_ptr_null(module.remoteManifest);

  // Stale file MUST survive partial commit
  ck_assert(SDL_GetPathInfo(stalePath, NULL));

  char mfPath[MAX_OS_PATH];
  Str_Format(mfPath, sizeof(mfPath), "%s/manifest.mf", gameDir);

  HashTable *saved = Test_ReadManifestFile(mfPath);
  ck_assert_ptr_nonnull(saved);
  ck_assert_uint_eq(saved->count, 5);

  const ManifestEntry *e;

  e = $(saved, get, (ident) "unchanged.txt");
  ck_assert_ptr_nonnull(e);
  ck_assert_str_eq(e->hash, "aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa");
  ck_assert_int_eq(e->size, 100);

  e = $(saved, get, (ident) "updated_done.txt");
  ck_assert_ptr_nonnull(e);
  ck_assert_str_eq(e->hash, "22222222222222222222222222222222");
  ck_assert_int_eq(e->size, 250);

  e = $(saved, get, (ident) "new_done.txt");
  ck_assert_ptr_nonnull(e);
  ck_assert_str_eq(e->hash, "44444444444444444444444444444444");
  ck_assert_int_eq(e->size, 500);

  // Still-pending modified file keeps its OLD local hash so next run resumes it
  e = $(saved, get, (ident) "updated_pending.txt");
  ck_assert_ptr_nonnull(e);
  ck_assert_str_eq(e->hash, "cccccccccccccccccccccccccccccccc");
  ck_assert_int_eq(e->size, 300);

  // Still-pending and in-flight new files MUST NOT be recorded as current
  ck_assert_ptr_null($(saved, get, (ident) "new_pending.txt"));
  ck_assert_ptr_null($(saved, get, (ident) "new_inflight.txt"));

  // Stale entry stays tracked so the next complete sync prunes it
  e = $(saved, get, (ident) "stale.txt");
  ck_assert_ptr_nonnull(e);
  ck_assert_str_eq(e->hash, "dddddddddddddddddddddddddddddddd");

  // Simulate next launch resuming from the checkpointed manifest
  HashTable *nextRemote = Manifest_Parse(remoteText, sizeof(remoteText) - 1);
  $(nextRemote, enumerate, Installer_MarkPending, NULL);
  $(saved, enumerate, Installer_MarkStale, NULL);

  InstallerCompare resumed = { .local = saved };
  $(nextRemote, enumerate, Installer_CompareEntry, &resumed);

  // Only the 3 unfinished files should remain pending
  ck_assert_int_eq(resumed.filesTotal, 3);
  ck_assert_int_eq(((ManifestEntry *) $(nextRemote, get, (ident) "unchanged.txt"))->status, ENTRY_CURRENT);
  ck_assert_int_eq(((ManifestEntry *) $(nextRemote, get, (ident) "updated_done.txt"))->status, ENTRY_CURRENT);
  ck_assert_int_eq(((ManifestEntry *) $(nextRemote, get, (ident) "new_done.txt"))->status, ENTRY_CURRENT);
  ck_assert_int_eq(((ManifestEntry *) $(nextRemote, get, (ident) "updated_pending.txt"))->status, ENTRY_PENDING);
  ck_assert_int_eq(((ManifestEntry *) $(nextRemote, get, (ident) "new_pending.txt"))->status, ENTRY_PENDING);
  ck_assert_int_eq(((ManifestEntry *) $(nextRemote, get, (ident) "new_inflight.txt"))->status, ENTRY_PENDING);
  ck_assert_int_eq(((ManifestEntry *) $(saved, get, (ident) "stale.txt"))->status, ENTRY_STALE);

  Manifest_Free(nextRemote);
  Manifest_Free(saved);
  Installer_RemoveTree(dataDir);

} END_TEST

START_TEST(check_Installer_CommitPartial_no_local) {

  char *cwd = SDL_GetCurrentDirectory();
  char dataDir[MAX_OS_PATH];
  Str_Format(dataDir, sizeof(dataDir), "%stest-home/installer-partial-fresh", cwd ? cwd : "./");
  SDL_free(cwd);

  Installer_RemoveTree(dataDir);

  char mfPath[MAX_OS_PATH];
  Str_Format(mfPath, sizeof(mfPath), "%s/default/manifest.mf", dataDir);

  static const char remoteText[] =
    "11111111111111111111111111111111 100 done.txt\n"
    "22222222222222222222222222222222 200 pending.txt\n";

  // Game 0 without an existing local manifest (fresh install after archive fallback) must NOT
  // create manifest.mf, so the next launch still retries the cold-start archives.
  HashTable *remote = Manifest_Parse(remoteText, sizeof(remoteText) - 1);
  $(remote, enumerate, Installer_MarkPending, NULL);
  ((ManifestEntry *) $(remote, get, (ident) "done.txt"))->status = ENTRY_CURRENT;

  module.game = 0;
  module.localManifest = NULL;
  module.remoteManifest = remote;

  Installer_CommitPartialToDir(dataDir, "default");

  ck_assert_ptr_null(module.localManifest);
  ck_assert_ptr_null(module.remoteManifest);
  ck_assert(!SDL_GetPathInfo(mfPath, NULL));

  // Secondary games (module.game > 0, e.g. ctf) sync file by file and DO checkpoint their first
  // sync, recording only completed entries.
  char ctfMfPath[MAX_OS_PATH];
  Str_Format(ctfMfPath, sizeof(ctfMfPath), "%s/ctf/manifest.mf", dataDir);

  HashTable *ctfRemote = Manifest_Parse(remoteText, sizeof(remoteText) - 1);
  $(ctfRemote, enumerate, Installer_MarkPending, NULL);
  ((ManifestEntry *) $(ctfRemote, get, (ident) "done.txt"))->status = ENTRY_CURRENT;

  module.game = 1;
  module.localManifest = NULL;
  module.remoteManifest = ctfRemote;

  Installer_CommitPartialToDir(dataDir, "ctf");

  ck_assert_ptr_null(module.localManifest);
  ck_assert_ptr_null(module.remoteManifest);

  HashTable *saved = Test_ReadManifestFile(ctfMfPath);
  ck_assert_ptr_nonnull(saved);
  ck_assert_uint_eq(saved->count, 1);
  ck_assert_ptr_nonnull($(saved, get, (ident) "done.txt"));
  ck_assert_ptr_null($(saved, get, (ident) "pending.txt"));

  Manifest_Free(saved);
  Installer_RemoveTree(dataDir);

} END_TEST

START_TEST(check_Installer_CommitPartial_preserves_manifest_on_write_error) {

  char *cwd = SDL_GetCurrentDirectory();
  char dataDir[MAX_OS_PATH];
  Str_Format(dataDir, sizeof(dataDir), "%stest-home/installer-partial-err", cwd ? cwd : "./");
  SDL_free(cwd);

  Installer_RemoveTree(dataDir);

  char gameDir[MAX_OS_PATH], mfPath[MAX_OS_PATH], tmpPath[MAX_OS_PATH];
  Str_Format(gameDir, sizeof(gameDir), "%s/default", dataDir);
  Str_Format(mfPath, sizeof(mfPath), "%s/manifest.mf", gameDir);
  Str_Format(tmpPath, sizeof(tmpPath), "%s/manifest.tmp", gameDir);
  ck_assert(SDL_CreateDirectory(gameDir));

  static const char localText[] =
    "aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa 100 a.txt\n";
  static const char remoteText[] =
    "11111111111111111111111111111111 150 a.txt\n"
    "22222222222222222222222222222222 200 b.txt\n";

  // Seed existing valid manifest.mf on disk
  HashTable *seed = Manifest_Parse(localText, sizeof(localText) - 1);
  ck_assert_int_eq(Manifest_WriteFile(mfPath, seed), 1);
  Manifest_Free(seed);

  // Block manifest.tmp with a non-empty directory so opening it fails
  ck_assert(SDL_CreateDirectory(tmpPath));
  char blockerPath[MAX_OS_PATH];
  Str_Format(blockerPath, sizeof(blockerPath), "%s/keep", tmpPath);
  FILE *blocker = fopen(blockerPath, "wb");
  ck_assert_ptr_nonnull(blocker);
  fclose(blocker);

  HashTable *local = Manifest_Parse(localText, sizeof(localText) - 1);
  HashTable *remote = Manifest_Parse(remoteText, sizeof(remoteText) - 1);
  $(remote, enumerate, Installer_MarkPending, NULL);
  ((ManifestEntry *) $(remote, get, (ident) "a.txt"))->status = ENTRY_CURRENT;

  module.localManifest = local;
  module.remoteManifest = remote;

  Installer_CommitPartialToDir(dataDir, "default");

  ck_assert_ptr_null(module.localManifest);
  ck_assert_ptr_null(module.remoteManifest);

  // Existing manifest.mf MUST remain intact
  HashTable *saved = Test_ReadManifestFile(mfPath);
  ck_assert_ptr_nonnull(saved);
  ck_assert_uint_eq(saved->count, 1);
  const ManifestEntry *e = $(saved, get, (ident) "a.txt");
  ck_assert_ptr_nonnull(e);
  ck_assert_str_eq(e->hash, "aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa");
  Manifest_Free(saved);

  Installer_RemoveTree(tmpPath);

#if !defined(_WIN32)
  // Simulate full disk (RLIMIT_FSIZE = 0): Manifest_WriteFile must fail on fclose/fprintf,
  // clean up manifest.tmp, and preserve the existing manifest.mf untouched.
  struct rlimit oldLimit;
  if (getrlimit(RLIMIT_FSIZE, &oldLimit) == 0) {
    void (*oldSig)(int) = signal(SIGXFSZ, SIG_IGN);
    struct rlimit zeroLimit = { .rlim_cur = 0, .rlim_max = oldLimit.rlim_max };
    ck_assert_int_eq(setrlimit(RLIMIT_FSIZE, &zeroLimit), 0);

    HashTable *local2 = Manifest_Parse(localText, sizeof(localText) - 1);
    HashTable *remote2 = Manifest_Parse(remoteText, sizeof(remoteText) - 1);
    $(remote2, enumerate, Installer_MarkPending, NULL);
    ((ManifestEntry *) $(remote2, get, (ident) "a.txt"))->status = ENTRY_CURRENT;

    module.localManifest = local2;
    module.remoteManifest = remote2;

    Installer_CommitPartialToDir(dataDir, "default");

    setrlimit(RLIMIT_FSIZE, &oldLimit);
    signal(SIGXFSZ, oldSig);

    ck_assert(!SDL_GetPathInfo(tmpPath, NULL));

    HashTable *intact = Test_ReadManifestFile(mfPath);
    ck_assert_ptr_nonnull(intact);
    ck_assert_uint_eq(intact->count, 1);
    const ManifestEntry *e2 = $(intact, get, (ident) "a.txt");
    ck_assert_ptr_nonnull(e2);
    ck_assert_str_eq(e2->hash, "aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa");
    Manifest_Free(intact);
  }
#endif

  Installer_RemoveTree(dataDir);

} END_TEST

/**
 * @brief Test entry point.
 */
int32_t main(int32_t argc, char **argv) {

  Test_Init(argc, argv);

  TCase *tcase = tcase_create("check_installer");
  tcase_add_checked_fixture(tcase, setup, teardown);

  tcase_add_test(tcase, check_Installer_CompareVersions);
  tcase_add_test(tcase, check_Installer_IsUpdate);
  tcase_add_test(tcase, check_Installer_NewestRelease);
  tcase_add_test(tcase, check_Installer_NewestRelease_none);
  tcase_add_test(tcase, check_Installer_product);
  tcase_add_test(tcase, check_Installer_IsRetryableStatus);
  tcase_add_test(tcase, check_Installer_GetWithRetry_recovers);
  tcase_add_test(tcase, check_Installer_GetWithRetry_permanent);
  tcase_add_test(tcase, check_Installer_GetWithRetry_cancelled);
  tcase_add_test(tcase, check_Installer_CommitPartial);
  tcase_add_test(tcase, check_Installer_CommitPartial_no_local);
  tcase_add_test(tcase, check_Installer_CommitPartial_preserves_manifest_on_write_error);

  Suite *suite = suite_create("check_installer");
  suite_add_tcase(suite, tcase);

  SRunner *runner = srunner_create(suite);
  srunner_run_all(runner, CK_VERBOSE);
  const int32_t failed = srunner_ntests_failed(runner);
  srunner_free(runner);

  Test_Shutdown();
  return failed;
}
