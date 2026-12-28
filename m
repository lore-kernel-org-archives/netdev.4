Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798444077;
	b=Hvl4+2/BW6jC3N1BfOSxeQ6ZpWHJirx/FFSO8RMs0FNnVyc5xN17Hl+7W+dRT/GL7FFl
	 icFhyLlaGM+GwSxXzlSEbzPMEB3FoywS7jikKBFbeEie8UpERDSanQv+wCE9ZFfxsrTpp
	 HXF8lVhTuRbNnxsXwp0X6WSTxN6SAJABTF4y5baQyRLvEAhqDjeHhkEEHnaWbOA//FvPf
	 sPBJTocQk9Yox8LsUGghjWFIqPDKb6PLQhRhVqpzgiQNxQfy7/oAnNrOU7eUnLt1I+jEK
	 s1gZxyOQXHaz+1jxeQlZcOr3RQiNfgfc4C0Iuaf6x7uiEMjhFk8MaK5l1in4tuWADhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798444077;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=KUHh1h6Oe4OvaPXnUXBHY52owJ/3sSipTXAAzTMzKSE=;
	b=4Wu9lczxXEmUj0r0rDderwTBYmupDIFWWWo0yPJI+ngLnwll5YC3ne9dkYvGs1Lpahmd
	 MNOWkrjzK2uCEhgeMCw+hRY6/mpk09YNE43fDiFQSdr3K6SytsgKnAdDz5+fChYnQesAA
	 AgJtnJ/a3eJ/YRnf0SOs7OMZrk1k9oBz+d5yT8NY7f+k1fXOM7y6cQYXJFIHCkfDpsxA9
	 BU/vacNA9BD6EuZ2sMT2XfuvzB6neNme0ze9ppUeqjFR1XRVLHaR5DAMddKq0gseDKw6O
	 DqlNucviZsIlUU1+xR6bXbTbTkoZYULgvEXtemgsromXB0IM1pW9Vd+Ehs30N0VSUCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="n/OEaBHN";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 051D2606A68C
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 07:47:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n/OEaBHN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D533B1F000D9;
	Mon, 28 Dec 2026 07:47:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798444076;
	bh=KUHh1h6Oe4OvaPXnUXBHY52owJ/3sSipTXAAzTMzKSE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=n/OEaBHNvwhAZ8EifZHlFxu+x6m118qmOfrzbuUY6KgWT0vs4E34IBGiIouFGFhu/
	 xdrdGE8qI4LAQOTLCUL4q+XNIYIzicQYPT7soUxdxQcQvsbHD9me4pqwpASYLIRcmA
	 WWSeQ9Kmq9aWUUkOKoOWeNWmF2xlQwN1O4MTxyqPY7rOgKtn0tZXjV+VN6ozDKheER
	 a5UQ1hN6Uf0tgy+JvEZR8xsLLrDT4jHbiJY0CDf+J4g/0zNb/HQ5yqYYofn1nnr+Nw
	 SU37eAec+oA+JkDGfxgcR77hWsDbzaDq/H8jqfN2MJzZ+wqtRGxdxmgVtt+NhXRkqp
	 Q6mSx9p4oHETQ==
Subject:
 Re: [PATCH net v2 2/2] selftests: net: add CBS link change notifier test
From: netdev-bot+sashiko@kernel.org
To: zhiqizhangg@gmail.com
Cc: vinicius.gomes@intel.com, netdev@vger.kernel.org, xuanqiang.luo@linux.dev,
 victor@mojatatu.com, jhs@mojatatu.com, jiri@resnulli.us, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org
Date: Mon, 28 Dec 2026 07:47:55 +0000
Message-ID: <179844407541.179043.10410355393530205275@kernel.org>
In-Reply-To: <1810d3d60b992729abf0821fc8163ca4552658ac.1798096720.git.zhiqizhangg@gmail.com>
References: <1810d3d60b992729abf0821fc8163ca4552658ac.1798096720.git.zhiqizhangg@gmail.com>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 12 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 4 · Low: 8

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] `cbs_notifier.c` is a complete standalone test with its own
  `main()`, TAP plan and results, but…
- [Medium] In `cbs_notifier.c`, every `fail()` call, failed
  `ip`/`tc`/`ethtool` command, TAP receive timeout in `measure()` and…
- [Medium] `run_scenario()` in `cbs_notifier.c` decides that CBS 'tracks
  the new link speed' only by checking that `notified[i] > refreshed[i]…
- [Medium] `measure()` in `cbs_notifier.c` takes its timestamps in the
  userspace reader after `poll()`/`read()`, over a window of only about…
- [Low] The patch adds a new generated binary, `cbs_notifier`, but does
  not add it to `tools/testing/selftests/net/.gitignore`.
- [Low] The check behind 'both CBS instances track the new link speed' in
  `run_scenario()` has only a lower bound.
- [Low] In `cbs_notifier.c`, `send_frames()` records a `send()` failure
  in `tx.error` and exits, but `measure()` checks `tx.error` only after…
- [Low] When the test is not run as root, or `ip`, `tc` or `ethtool` is
  missing, `main()` in `cbs_notifier.c` records two skipped subtests and…
- [Low] selftests: net: have_command() calls exit(2) in parent breaking
  TAP exit
- [Low] selftests: net: set_carrier() busy-spins on POLLERR/POLLHUP
  without POLLIN
- [Low] selftests: net: wrong pthread_create() errno and poll() error in
  measure()
- [Low] selftests: net: unchecked if_nametoindex() in measure() and
  set_carrier()

--

selftests: net: add CBS link change notifier test

This commit adds a selftest that creates two software CBS qdiscs below a prio
root on a TAP device, changes the advertised link speed, and measures shaped
throughput after NETDEV_UP and NETDEV_CHANGE. The measured rates are compared
with the rates seen after reapplying the same CBS parameters. A CBS instance
on a second TAP device checks that unrelated devices are left alone.

> diff --git a/tools/testing/selftests/net/Makefile b/tools/testing/selftests/net/Makefile
> index 5c9bec88f8cd7..ac2e712999c76 100644
> --- a/tools/testing/selftests/net/Makefile
> +++ b/tools/testing/selftests/net/Makefile
> @@ -150,6 +150,7 @@ TEST_PROGS_EXTENDED := \
>  
>  TEST_GEN_FILES := \
>  	bind_bhash \
> +	cbs_notifier \
>  	cmsg_sender \

[Severity: Medium]
Will this test ever be executed by the kselftest runner? cbs_notifier.c has
its own main(), plan and results, but TEST_GEN_FILES entries are only built
and installed.

The run_tests target in tools/testing/selftests/lib.mk passes just these
variables:

	@$(call RUN_TESTS, $(TEST_GEN_PROGS) $(TEST_CUSTOM_PROGS) $(TEST_PROGS))

EMIT_TESTS iterates over the same three for the installed test list, and no
script in TEST_PROGS invokes the cbs_notifier binary.

Should this entry be in TEST_GEN_PROGS instead?

[Severity: Low]
Should cbs_notifier also be added to tools/testing/selftests/net/.gitignore,
between busy_poller and cmsg_sender? As it stands, an in-tree build of the net
selftests leaves an untracked binary behind.

[ ... ]

> diff --git a/tools/testing/selftests/net/cbs_notifier.c b/tools/testing/selftests/net/cbs_notifier.c
> new file mode 100644
> index 0000000000000..c63241133ef7c
> --- /dev/null
> +++ b/tools/testing/selftests/net/cbs_notifier.c
> @@ -0,0 +1,414 @@

[ ... ]

> +static double measure(const char *dev, int tap, int band, const char *phase)
> +{

[ ... ]

> +	if (pthread_create(&thread, NULL, send_frames, &tx))
> +		fail("pthread_create");
> +	while (n < COUNT) {
> +		if (poll(&pfd, 1, 10000) <= 0) {
> +			fprintf(stderr, "TAP timeout after %d frames\n", n);
> +			exit(2);
> +		}
> +		len = read(tap, buffer, sizeof(buffer));
> +		if (len < 0)
> +			fail("TAP read");
> +		if (len != SIZE || memcmp(buffer, tx.frame, SIZE))
> +			continue;
> +		last = timestamp();
> +		if (!n)
> +			first = last;
> +		n++;
> +	}

[Severity: Low]
Does this report the right error? pthread_create() returns the error
number and does not set errno, but fail() uses perror(), so the message
will describe whatever errno happened to hold before the call. Could
measure() save the return value and assign it to errno before calling
fail(), as is done for tx.error further down?

The poll() check just below has a similar problem. It tests for <= 0, so
a negative return such as EINTR is printed as "TAP timeout after %d
frames" and the actual errno is lost. Could the < 0 case be handled
separately from the timeout?

Both only affect diagnostics, but they would point someone debugging a
failed run in the wrong direction.

[Severity: Medium]
Can reader scheduling latency in measure() make this test fail on a correctly
fixed kernel? The timestamps are taken in userspace after read() returns, and
the window is short: 199 frames of 1500 bytes at 50 Mbit/s is about 48 ms.

The sender thread starts independently of the reader, and tun_net_xmit()
queues frames in the tx ring while the reader is not running. A late reader
then drains them in a burst, which shortens the measured interval.

With the 0.6 ratio used in run_scenario():

  - about 20 ms of delay before the first read of an
    after_identical_tc_change run inflates refreshed[] enough to fail

  - about 32 ms of extra delay during a notified run lowers notified[]
    enough to fail

Each band and phase is sampled only once, with no retry and no
KSFT_MACHINE_SLOW handling. Would a longer window, repeated samples or a
slow-machine allowance make sense here?

> +	pthread_join(thread, NULL);
> +	if (tx.error) {
> +		errno = tx.error;
> +		fail("send");
> +	}

[Severity: Low]
Is this tx.error check reachable after a real send() failure? send_frames()
stores the error and stops sending:

	if (send(tx->fd, tx->frame, SIZE, 0) != SIZE) {
		tx->error = errno;
		break;
	}

Fewer than COUNT frames then arrive, so the while (n < COUNT) loop in
measure() can only end through the 10 second poll() timeout. That path prints
the TAP timeout message and calls exit(2), and the errno from send() is never
reported.

Could the timeout path look at tx.error, or could the sender wake the reader
on failure?

[ ... ]

> +static int run_scenario(bool change, bool unrelated)
> +{

[ ... ]

> +	for (band = 1; band <= 2; band++)
> +		refreshed[band - 1] = measure(DEV, tap, band, "after_identical_tc_change");
> +	pass = notified[0] > refreshed[0] * .6 &&
> +	       notified[1] > refreshed[1] * .6;
> +	ksft_print_msg("%s: both CBS instances track the new link speed\n",
> +		       pass ? "PASS" : "FAIL");

[Severity: Medium]
Can this comparison in run_scenario() pass while the port rate is still
stale? Nothing checks that refreshed[] reflects the new 100 Mbit/s speed, or
that it differs from what the old 10 Mbit/s speed would give.

There seem to be two ways for both rates to end up similar:

  - cbs_dev_notifier() and cbs_set_port_rate() both use cbs_get_port_rate(),
    which falls back to SPEED_10 without reporting an error. If that helper
    returns the wrong speed, both measurements are equally low.

  - cbs_dequeue_soft() paces frames with the qdisc watchdog. Without active
    high resolution timers, hrtimers are serviced once per jiffy from
    hrtimer_run_queues(). The stale interval of about 1.32 ms and the
    refreshed interval of about 0.24 ms are both below a 4 ms tick at HZ=250,
    so both runs give roughly one frame per tick.

In the second case, would the original bug this test targets go undetected?
Could the test also check refreshed[] against an absolute expected rate, or
against a baseline measured at 10 Mbit/s?

[Severity: Low]
Should this check in run_scenario() also have an upper bound? If
cbs_dev_notifier() stored a port_rate that is too high, cbs_dequeue_soft()
would compute a shorter delay and notified[] would land well above
refreshed[], but the test would still report that both instances track the
new link speed.

The check for the unrelated device just below is already bounded on both
sides.

> +	if (unrelated) {
> +		bool control_pass = control_after > control_before * .6 &&
> +				    control_after < control_before / .6;

[ ... ]

> +static int run_case(bool change)
> +{

[ ... ]

> +	switch (WEXITSTATUS(status)) {
> +	case 0:
> +		return KSFT_PASS;
> +	case 1:
> +		return KSFT_FAIL;
> +	default:
> +		return KSFT_SKIP;
> +	}
> +}

[Severity: Medium]
Does this default case in run_case() hide functional failures as skips? Exit
status 2 is used for missing prerequisites, but also for failures after setup
has succeeded:

  - the TAP receive timeout in measure()
  - a failed ip, tc or ethtool command in run(), including the later
    tc qdisc change step
  - a missing carrier notification in set_carrier()

For example, if CBS stops forwarding frames after a link change:

measure()
  poll() times out
  exit(2)
run_case()
  returns KSFT_SKIP
main()
  ksft_finished() counts the skip toward the plan and exits with 0

Could failures after setup be reported as KSFT_FAIL, keeping KSFT_SKIP for
missing prerequisites only?

> +
> +int main(void)
> +{

[ ... ]

> +	if (!can_run) {
> +		ksft_test_result_skip("NETDEV_UP updates all CBS instances\n");
> +		ksft_test_result_skip("NETDEV_CHANGE updates all CBS instances\n");
> +		ksft_finished();
> +	}

[Severity: Low]
When the test is not run as root, or ip, tc or ethtool is missing, should
main() exit with KSFT_SKIP here? ksft_finished() counts skipped tests toward
the plan, so the program exits with KSFT_PASS even though neither scenario
ran.

run_one() in kselftest/runner.sh looks only at the exit status, so it reports
the executable as passed. Would ksft_exit_skip(), called before the plan is
set, fit better for this case?

[ ... ]

> @@ -0,0 +1,414 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/* Standalone CBS notifier regression test. Run as root. */
> +#define _GNU_SOURCE
> +#include <arpa/inet.h>
> +#include <errno.h>
> +#include <fcntl.h>
> +#include <limits.h>
> +#include <linux/if_tun.h>
> +#include <linux/rtnetlink.h>
> +#include <net/if.h>
> +#include <netpacket/packet.h>
> +#include <poll.h>
> +#include <pthread.h>
> +#include <sched.h>
> +#include <stdbool.h>
> +#include <stdint.h>
> +#include <stdio.h>
> +#include <stdlib.h>
> +#include <string.h>
> +#include <sys/ioctl.h>
> +#include <sys/socket.h>
> +#include <sys/utsname.h>
> +#include <sys/wait.h>
> +#include <time.h>
> +#include <unistd.h>
> +
> +#include "kselftest.h"
> +
> +#define DEV "cbstest0"
> +#define CONTROL_DEV "cbscontrol0"
> +#define COUNT 200
> +#define SIZE 1500
> +#define CMD(...) run((char *const[]){__VA_ARGS__, NULL})
> +
> +static void fail(const char *what)
> +{
> +	perror(what);
> +	exit(2);
> +}
> +
> +static bool have_command(const char *name)
> +{
> +	const char *env_path = getenv("PATH");
> +	char *path, *saved, *dir;
> +	bool found = false;
> +
> +	if (!env_path)
> +		env_path = "/sbin:/usr/sbin:/bin:/usr/bin";
> +
> +	path = strdup(env_path);
> +	if (!path)
> +		fail("strdup");
> +
> +	for (dir = strtok_r(path, ":", &saved); dir;
> +	     dir = strtok_r(NULL, ":", &saved)) {
> +		char full[PATH_MAX];
> +
> +		snprintf(full, sizeof(full), "%s/%s", dir, name);
> +		if (!access(full, X_OK)) {
> +			found = true;
> +			break;
> +		}
> +	}
> +
> +	free(path);
> +	return found;
> +}
> +
> +static void run(char *const argv[])
> +{
> +	pid_t pid = fork();
> +	int status;
> +
> +	if (pid < 0)
> +		fail("fork");
> +	if (!pid) {
> +		execvp(argv[0], argv);
> +		fail(argv[0]);
> +	}
> +	if (waitpid(pid, &status, 0) != pid)
> +		fail("waitpid");
> +	if (!WIFEXITED(status) || WEXITSTATUS(status)) {
> +		fprintf(stderr, "command failed: %s\n", argv[0]);
> +		exit(2);
> +	}
> +}
> +
> +static void configure_cbs(char *verb, int band)
> +{
> +	char parent[16], handle[16];
> +
> +	snprintf(parent, sizeof(parent), "1:%d", band);
> +	snprintf(handle, sizeof(handle), "%d0:", band);
> +	CMD("tc", "qdisc", verb, "dev", DEV, "parent", parent,
> +	    "handle", handle, "cbs", "idleslope", "50000",
> +	    "sendslope", "-50000", "hicredit", "750",
> +	    "locredit", "-750", "offload", "0");
> +}
> +
> +struct sender {
> +	int fd;
> +	unsigned char frame[SIZE];
> +	int error;
> +};
> +
> +static void *send_frames(void *arg)
> +{
> +	struct sender *tx = arg;
> +	int i;
> +
> +	for (i = 0; i < COUNT; i++) {
> +		if (send(tx->fd, tx->frame, SIZE, 0) != SIZE) {
> +			tx->error = errno;
> +			break;
> +		}
> +	}
> +	return NULL;
> +}
> +
> +static uint64_t timestamp(void)
> +{
> +	struct timespec ts;
> +
> +	if (clock_gettime(CLOCK_MONOTONIC, &ts))
> +		fail("clock_gettime");
> +	return (uint64_t)ts.tv_sec * 1000000000 + ts.tv_nsec;
> +}
> +
> +static double measure(const char *dev, int tap, int band, const char *phase)
> +{
> +	struct sockaddr_ll addr = {
> +		.sll_family = AF_PACKET,
> +		.sll_protocol = htons(0x88b5),
> +	};
> +	struct sender tx = {};
> +	struct pollfd pfd = {.fd = tap, .events = POLLIN};
> +	unsigned char buffer[65536];
> +	uint64_t first = 0, last = 0;
> +	unsigned int priority = 0x10000 | band;
> +	pthread_t thread;
> +	double seconds, mbps;
> +	int n = 0;
> +	ssize_t len;
> +
> +	while (poll(&pfd, 1, 0) > 0)
> +		if (read(tap, buffer, sizeof(buffer)) < 0)
> +			fail("drain TAP");
> +	tx.fd = socket(AF_PACKET, SOCK_RAW, htons(0x88b5));
> +	if (tx.fd < 0)
> +		fail("socket");
> +	addr.sll_ifindex = if_nametoindex(dev);

[Severity: Low]
Should the return value of if_nametoindex() be checked here? It returns
0 on error, and the bind() below does not catch that, because
packet_bind() accepts sll_ifindex 0 as a bind to no specific device.

send() in send_frames() then fails with ENXIO, no frames arrive, and
measure() waits for the full 10 second poll() timeout before reporting a
TAP timeout instead of the lookup failure.

set_carrier() has the same unchecked call when it initializes index. No
RTM_NEWLINK message carries ifi_index 0, so the loop there would discard
every notification until the 5 second deadline and report ETIMEDOUT.

Could both callers call fail("if_nametoindex") when it returns 0?

> +	if (bind(tx.fd, (struct sockaddr *)&addr, sizeof(addr)))
> +		fail("bind");
> +	if (setsockopt(tx.fd, SOL_SOCKET, SO_PRIORITY, &priority, sizeof(priority)))
> +		fail("SO_PRIORITY");
> +	memset(tx.frame, band, sizeof(tx.frame));
> +	memcpy(tx.frame, "\x02\x00\x00\x00\x00\x02"
> +	       "\x02\x00\x00\x00\x00\x01\x88\xb5", 14);
> +	if (pthread_create(&thread, NULL, send_frames, &tx))
> +		fail("pthread_create");
> +	while (n < COUNT) {
> +		if (poll(&pfd, 1, 10000) <= 0) {
> +			fprintf(stderr, "TAP timeout after %d frames\n", n);
> +			exit(2);
> +		}
> +		len = read(tap, buffer, sizeof(buffer));
> +		if (len < 0)
> +			fail("TAP read");
> +		if (len != SIZE || memcmp(buffer, tx.frame, SIZE))
> +			continue;
> +		last = timestamp();
> +		if (!n)
> +			first = last;
> +		n++;
> +	}
> +	pthread_join(thread, NULL);
> +	if (tx.error) {
> +		errno = tx.error;
> +		fail("send");
> +	}
> +	close(tx.fd);
> +	seconds = (last - first) / 1e9;
> +	mbps = (COUNT - 1) * SIZE * 8 / seconds / 1e6;
> +	ksft_print_msg("phase=%s dev=%s band=%d frames=%d seconds=%.6f mbps=%.3f\n",
> +		       phase, dev, band, n, seconds, mbps);
> +	fflush(stdout);
> +	return mbps;
> +}
> +
> +static int open_tap(const char *dev)
> +{
> +	struct ifreq ifr = {.ifr_flags = IFF_TAP | IFF_NO_PI};
> +	char ipv6_path[128];
> +	FILE *setting;
> +	int tap;
> +
> +	tap = open("/dev/net/tun", O_RDWR | O_CLOEXEC);
> +	if (tap < 0)
> +		fail("open TAP");
> +	snprintf(ifr.ifr_name, sizeof(ifr.ifr_name), "%s", dev);
> +	if (ioctl(tap, TUNSETIFF, &ifr))
> +		fail("TUNSETIFF");
> +	snprintf(ipv6_path, sizeof(ipv6_path),
> +		 "/proc/sys/net/ipv6/conf/%s/disable_ipv6", dev);
> +	setting = fopen(ipv6_path, "w");
> +	if (setting) {
> +		fputs("1\n", setting);
> +		fclose(setting);
> +	}
> +	return tap;
> +}
> +
> +static int link_monitor(void)
> +{
> +	struct sockaddr_nl addr = {
> +		.nl_family = AF_NETLINK,
> +		.nl_groups = RTMGRP_LINK,
> +	};
> +	int fd = socket(AF_NETLINK, SOCK_RAW | SOCK_CLOEXEC, NETLINK_ROUTE);
> +
> +	if (fd < 0 || bind(fd, (struct sockaddr *)&addr, sizeof(addr)))
> +		fail("link monitor");
> +	return fd;
> +}
> +
> +static void set_carrier(int tap, int monitor, bool on)
> +{
> +	unsigned int carrier = on;
> +	unsigned int index = if_nametoindex(DEV);
> +	struct pollfd pfd = {.fd = monitor, .events = POLLIN};
> +	uint64_t deadline = timestamp() + 5000000000ULL;
> +
> +	if (ioctl(tap, TUNSETCARRIER, &carrier))
> +		fail("TUNSETCARRIER");
> +	/* Wait for linkwatch's RTM_NEWLINK after its NETDEV_CHANGE notifier. */
> +	for (;;) {
> +		char buffer[8192];
> +		struct nlmsghdr *nh;
> +		ssize_t len;
> +
> +		if (timestamp() >= deadline) {
> +			errno = ETIMEDOUT;
> +			fail("carrier notification");
> +		}
> +		if (poll(&pfd, 1, 1000) < 0)
> +			fail("link monitor poll");
> +		if (!(pfd.revents & POLLIN))

[Severity: Low]
Can this loop in set_carrier() spin if the netlink socket reports an
error? poll() returns POLLERR, POLLHUP and POLLNVAL even when only
POLLIN was requested, and this check skips all of them.

For example, netlink_overrun() sets sk->sk_err to ENOBUFS. If nothing is
queued on the socket, datagram_poll() then reports EPOLLERR without
EPOLLIN:

set_carrier()
  poll() returns 1 immediately with POLLERR
  POLLIN is not set, continue
  recv() is never called, so sk->sk_err is never cleared

The loop then burns CPU until the 5 second deadline and reports
ETIMEDOUT, which hides the real socket error.

Could the code call recv() whenever poll() returns a positive value, so
that the existing len < 0 check reports the error? Or should it fail
explicitly on the error bits?

> +			continue;
> +		len = recv(monitor, buffer, sizeof(buffer), 0);
> +		if (len < 0)
> +			fail("link notification");
> +		for (nh = (struct nlmsghdr *)buffer; NLMSG_OK(nh, len);
> +		     nh = NLMSG_NEXT(nh, len)) {
> +			struct ifinfomsg *ifi = NLMSG_DATA(nh);
> +			struct rtattr *attr;
> +			int left;
> +
> +			if (nh->nlmsg_type != RTM_NEWLINK ||
> +			    nh->nlmsg_len < NLMSG_LENGTH(sizeof(*ifi)) ||
> +			    ifi->ifi_index != (int)index)
> +				continue;
> +			left = IFLA_PAYLOAD(nh);
> +			for (attr = IFLA_RTA(ifi); RTA_OK(attr, left);
> +			     attr = RTA_NEXT(attr, left)) {
> +				if (attr->rta_type == IFLA_CARRIER &&
> +				    RTA_PAYLOAD(attr) >= 1 &&
> +				    *(unsigned char *)RTA_DATA(attr) == carrier) {
> +					if (!(ifi->ifi_flags & IFF_UP)) {
> +						fprintf(stderr, "link was administratively down\n");
> +						exit(2);
> +					}
> +					ksft_print_msg("carrier=%u RTM_NEWLINK IFF_UP=1\n",
> +						       carrier);
> +					return;
> +				}
> +			}
> +		}
> +	}
> +}
> +
> +static int run_scenario(bool change, bool unrelated)
> +{
> +	double notified[2], refreshed[2], control_before = 0, control_after = 0;
> +	int tap, band, monitor = -1, control = -1;
> +	const char *phase;
> +	struct utsname uts;
> +	bool pass;
> +
> +	uname(&uts);
> +	ksft_print_msg("kernel=%s machine=%s event=%s unrelated=%d\n",
> +		       uts.release, uts.machine,
> +		       change ? "NETDEV_CHANGE" : "NETDEV_UP", unrelated);
> +	if (unshare(CLONE_NEWNET))
> +		fail("unshare");
> +	tap = open_tap(DEV);
> +	CMD("ip", "link", "set", "dev", DEV, "txqueuelen", "1000");
> +	CMD("ethtool", "-s", DEV, "speed", "10", "duplex", "full", "autoneg", "off");
> +	/* The CHANGE case never changes IFF_UP once CBS instances exist. */
> +	if (change)
> +		CMD("ip", "link", "set", "dev", DEV, "up");
> +	CMD("tc", "qdisc", "add", "dev", DEV, "root", "handle", "1:",
> +	    "prio", "bands", "3");
> +	configure_cbs("add", 1);
> +	configure_cbs("add", 2);
> +	if (unrelated) {
> +		control = open_tap(CONTROL_DEV);
> +		CMD("ip", "link", "set", "dev", CONTROL_DEV, "txqueuelen", "1000");
> +		CMD("ethtool", "-s", CONTROL_DEV, "speed", "10",
> +		    "duplex", "full", "autoneg", "off");
> +		CMD("ip", "link", "set", "dev", CONTROL_DEV, "up");
> +		CMD("tc", "qdisc", "add", "dev", CONTROL_DEV, "root", "handle", "1:",
> +		    "prio", "bands", "3");
> +		CMD("tc", "qdisc", "add", "dev", CONTROL_DEV, "parent", "1:1",
> +		    "handle", "10:", "cbs", "idleslope", "5000",
> +		    "sendslope", "-5000", "hicredit", "750",
> +		    "locredit", "-750", "offload", "0");
> +		control_before = measure(CONTROL_DEV, control, 1, "unrelated_before");
> +	}
> +	if (change) {
> +		monitor = link_monitor();
> +		set_carrier(tap, monitor, false);
> +	}
> +	CMD("ethtool", "-s", DEV, "speed", "100", "duplex", "full", "autoneg", "off");
> +	if (change) {
> +		set_carrier(tap, monitor, true);
> +		close(monitor);
> +	} else {
> +		CMD("ip", "link", "set", "dev", DEV, "up");
> +	}
> +	phase = change ? "after_NETDEV_CHANGE" : "after_NETDEV_UP";
> +	for (band = 1; band <= 2; band++)
> +		notified[band - 1] = measure(DEV, tap, band, phase);
> +	if (unrelated)
> +		control_after = measure(CONTROL_DEV, control, 1, "unrelated_after");
> +	configure_cbs("change", 1);
> +	configure_cbs("change", 2);
> +	for (band = 1; band <= 2; band++)
> +		refreshed[band - 1] = measure(DEV, tap, band, "after_identical_tc_change");
> +	pass = notified[0] > refreshed[0] * .6 &&
> +	       notified[1] > refreshed[1] * .6;
> +	ksft_print_msg("%s: both CBS instances track the new link speed\n",
> +		       pass ? "PASS" : "FAIL");
> +	if (unrelated) {
> +		bool control_pass = control_after > control_before * .6 &&
> +				    control_after < control_before / .6;
> +
> +		ksft_print_msg("%s: unrelated CBS instance keeps its own link speed\n",
> +			       control_pass ? "PASS" : "FAIL");
> +		pass &= control_pass;
> +		close(control);
> +	}
> +	close(tap);
> +	return pass ? 0 : 1;
> +}
> +
> +static int run_case(bool change)
> +{
> +	int status;
> +	pid_t pid;
> +
> +	pid = fork();
> +	if (pid < 0)
> +		ksft_exit_fail_perror("fork");
> +	if (!pid)
> +		exit(run_scenario(change, true));
> +	if (waitpid(pid, &status, 0) != pid)
> +		ksft_exit_fail_perror("waitpid");
> +	if (!WIFEXITED(status))
> +		return KSFT_FAIL;
> +
> +	switch (WEXITSTATUS(status)) {
> +	case 0:
> +		return KSFT_PASS;
> +	case 1:
> +		return KSFT_FAIL;
> +	default:
> +		return KSFT_SKIP;
> +	}
> +}
> +
> +int main(void)
> +{
> +	bool can_run = true;
> +	static const char * const cmds[] = { "ip", "tc", "ethtool" };
> +	int i;
> +
> +	ksft_print_header();
> +	ksft_set_plan(2);
> +
> +	if (geteuid()) {
> +		ksft_print_msg("needs root privileges\n");
> +		can_run = false;
> +	}
> +
> +	for (i = 0; i < ARRAY_SIZE(cmds); i++) {
> +		if (!have_command(cmds[i])) {
> +			ksft_print_msg("missing command: %s\n", cmds[i]);
> +			can_run = false;
> +		}
> +	}
> +
> +	if (!can_run) {
> +		ksft_test_result_skip("NETDEV_UP updates all CBS instances\n");
> +		ksft_test_result_skip("NETDEV_CHANGE updates all CBS instances\n");
> +		ksft_finished();
> +	}
> +
> +	ksft_test_result_report(run_case(false),
> +				"NETDEV_UP updates all CBS instances\n");
> +	ksft_test_result_report(run_case(true),
> +				"NETDEV_CHANGE updates all CBS instances\n");
> +
> +	ksft_finished();
> +}

[Severity: Low]
Should have_command() use a kselftest exit helper here rather than fail()?
Unlike the other fail() callers, it runs in the parent process, after
main() has already called ksft_print_header() and ksft_set_plan(2).

If strdup() fails, fail() calls exit(2) directly. In the forked child,
run_case() translates status 2, but in the parent it goes straight to
the kselftest runner, where 2 is KSFT_XFAIL. The TAP output also stops
after the plan, with no results, no "Bail out!" line and no totals.

Would ksft_exit_fail_perror("strdup") work here, as run_case() already
does for fork() and waitpid() failures?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1798096720.git.zhiqizhangg%40gmail.com
