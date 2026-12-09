Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796799383;
	b=oHR0ju4lIkoJU37ueWAKMUsCPHAcQsvbQtEBf0utKweV/7I7XnOtYrOUHDqZrlBpZVRj
	 Us663Sff38UOHnlBuZivVMw28nikZIf9aHdf3xKz7UlA5Pf5tRE8/piHic2iWV+ZLo3ug
	 1wjLdG3vssmCCdU2YKt9d174HG58RfVV+3w07Vs2bOiXu2hOO68jz4dxjR66I0yL8zn5A
	 CpwpZz2ygxAFDcyP72ooSQ1nhIMDuDonRvkxxUT1eGCM+FIdZmWvAgRZcouOLv3m0LodV
	 LYWS8Wh/DiPj5uY4GWvd46k6zMwiTLvbruxVfpXozhIsTmvahxwXttkuH3RVEwYjtHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796799383;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=fQaDhBsp1/1qKhmATaG4kqPqNwj79v/6mm5iuxZzi+0=;
	b=upLg9Y6BZ/4DzZEaTfdMnFECKE5Vl09t2vPZVxPNa1r64cMshCHKvYnZOBWglk4ovsDV
	 GSCMl4Xy7Nh3tAJBrxi2gbKY6tea7tSUVFcwF6AHEIcT7d7c9/yOzsasjANK1Wr+Xe0m2
	 qOzcB/KpECMxxKOsheF+wyRjno2O6qR2DlV4LnjGsjK5zuW7gy3rKOgN4aI91IXgMSScN
	 ru3LsxTWVo3w/lolNyFyNzlb6Am1V5AKVV7Ys1uY2fDmaj37vF4+kJSUDksrcAkEv8wnQ
	 Oqzuie3/bYtXc4Bulcq9d6B9D6HnVisDrv/S40K5U8Ed3iWI2ttoNhK8VYYRY1PGqHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=126.com;
	spf=pass smtp.mailfrom=126.com;
	dkim=pass header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=d+bt4sPh;
	arc=none smtp.remote-ip=220.197.31.9
Received: from m16.mail.126.com (m16.mail.126.com [220.197.31.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDFB8606A31D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 06:56:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDFB8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=126.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=126.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=d+bt4sPh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=fQ
	aDhBsp1/1qKhmATaG4kqPqNwj79v/6mm5iuxZzi+0=; b=d+bt4sPhnKnoTfeNrU
	DICcOJ1BgTnoeo7IR1W9Pyx9uB+rmEhHMsrTK7pPQ97GmYjx8HvnIzZf7qNaQq7P
	B867OheN5Iz8VeNeWpG9CmgUd1v/vPq/ly6KJZs0rWMTAVq3BPZOXhlFF7sO1SSi
	8TfoDEYbpQWApcjeNasBlyfy4=
Received: from localhost.localdomain (unknown [])
	by gzsmtp2 (Coremail) with SMTP id PSkvCgD3xedW+xhr87jOEA--.21664S2;
	Wed, 09 Dec 2026 14:55:20 +0800 (CST)
From: Linkui Xiao <xiaolinkui@126.com>
To: netdev-bot+sinfo@kernel.org
Cc: Linkui Xiao <xiaolinkui@126.com>,
	Eric Dumazet <edumazet@kernel.org>,
	Neal Cardwell <ncardwell@google.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	netdev@vger.kernel.org,
	"David S . Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Tim Fuechsel <t.fuechsel@gmx.de>,
	Lukas Prause <lukas.prause@ikt.uni-hannover.de>,
	Linkui Xiao <xiaolinkui@kylinos.cn>
Subject: Re: [PATCH net] tcp: roccet: reject bic_scale values that overflow cube_rtt_scale
Date: Wed,  9 Dec 2026 14:55:16 +0800
Message-Id: <20261209065516.381576-1-xiaolinkui@126.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <179678416234.3307.4079431848974479851@kernel.org>
References: <20261209023559.39919-1-xiaolinkui@126.com> <179678416234.3307.4079431848974479851@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:PSkvCgD3xedW+xhr87jOEA--.21664S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxtr18tw1rKrW8Zr1UCF45KFg_yoW3Jw1Upa
	18CFy5Gr4kGayUCrn7Zr4DCa4rCr9rCas8Xr1ktry2vr48Xw1IkFy0ka4ruF9Ikws5Ka12
	v3y2qw4jkr47taUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pioqcUUUUUU=
X-CM-SenderInfo: p0ld0z5lqn3xa6rslhhfrp/xtbBlRj1zGsY+1i5gAAA3d

Hi,

the missing information: this was found by an LLM-assisted code
inspection, not hit in production and not reported by syzbot.

I asked an LLM coding assistant (OpenAI Codex CLI) to audit the recent
additions in net/ipv4/ and net/ipv6/ for bugs and propose fixes. While
reviewing the new ROCCET module, it compared param_check() and
param_precompute() against the CUBIC code they are derived from and
noticed that the bic_scale > INT_MAX / 10 upper bound introduced in
CUBIC by commit 7d52b5d16afc ("tcp_cubic: fix divide by zero and endless
loop on bad module params") had not been carried over.

The assistant produced the fix, a draft changelog and a small userspace
reproducer; I reviewed the code and the call path (param_check() is
only called from roccet_register(), before param_precompute()) and the
reproducer results: bic_scale=2000000000 passes the old check and
bic_scale * 10 wraps to 2820130816, while the boundary value 214748364
is still accepted (214748364 * 10 = 2147483640 fits in int). The
reproducer source and its output are included below. The patched
module builds cleanly, and I verified the fix by loading the real
module on both a baseline and a patched kernel (observed output below).

I will not repost just for this; if the patch is reposted for other
reasons, the discovery information will be folded into the changelog.

Thanks,
Linkui

---
Reproducer (userspace; mirrors the int arithmetic of param_check() and
param_precompute(), old check vs. new check), followed by its output:

#include <stdio.h>
#include <limits.h>
#include <stdint.h>

typedef uint32_t u32;
typedef uint64_t u64;
#define BICTCP_BETA_SCALE 1024
#define BICTCP_HZ 10

static int beta = 717;
static int bic_scale;
static u32 cube_rtt_scale;
static u64 cube_factor;

static int param_check_old(void)
{
	if (beta <= 0 || beta >= BICTCP_BETA_SCALE)
		return -1;
	if (bic_scale <= 0)
		return -1;
	return 0;
}

static int param_check_new(void)
{
	if (beta <= 0 || beta >= BICTCP_BETA_SCALE)
		return -1;
	if (bic_scale <= 0 || bic_scale > INT_MAX / 10)
		return -1;
	return 0;
}

static void param_precompute(void)
{
	cube_rtt_scale = (bic_scale * 10);
	cube_factor = 1ull << (10 + 3 * BICTCP_HZ);
	cube_factor = cube_factor / (u32)(bic_scale * 10);
}

int main(void)
{
	int vals[] = {41, 214748364, 214748365, 300000000, 2000000000};
	unsigned int i;

	printf("INT_MAX/10 = %d\n\n", INT_MAX / 10);
	for (i = 0; i < sizeof(vals)/sizeof(vals[0]); i++) {
		bic_scale = vals[i];
		int old = param_check_old();
		int new = param_check_new();
		printf("bic_scale=%-11d old=%s new=%s",
		       bic_scale, old ? "REJECT" : "ACCEPT",
		       new ? "REJECT" : "ACCEPT");
		if (old == 0) {
			param_precompute();
			long long want = (long long)bic_scale * 10;
			printf("  cube_rtt_scale=%u want=%lld%s",
			       cube_rtt_scale, want,
			       (u64)want != cube_rtt_scale ? "  <-- OVERFLOW/wrong" : "");
		}
		printf("\n");
	}
	return 0;
}

Output:

INT_MAX/10 = 214748364

bic_scale=41          old=ACCEPT new=ACCEPT  cube_rtt_scale=410 want=410
bic_scale=214748364   old=ACCEPT new=ACCEPT  cube_rtt_scale=2147483640 want=2147483640
bic_scale=214748365   old=ACCEPT new=REJECT  cube_rtt_scale=2147483650 want=2147483650
bic_scale=300000000   old=ACCEPT new=REJECT  cube_rtt_scale=3000000000 want=3000000000
bic_scale=2000000000  old=ACCEPT new=REJECT  cube_rtt_scale=2820130816 want=20000000000  <-- OVERFLOW/wrong

For bic_scale=214748365 and 300000000 the u32 result still matches the
mathematical product, but the signed int multiply is undefined
behaviour regardless, which is why the bound is INT_MAX / 10 (as in
CUBIC) rather than UINT_MAX / 10.

A kernel-side test is provided as well. Unlike the userspace harness
above, it loads the real module, so it must run as root on the target
kernel with CONFIG_TCP_CONG_ROCCET=m:

  sh test-module.sh patched      # patched kernel
  sh test-module.sh unpatched    # baseline kernel

I ran this on a baseline and a patched kernel (CONFIG_TCP_CONG_ROCCET=m,
loading the module once per bic_scale value). Observed output:

Baseline (unpatched) kernel -- all four values load, no ROCCET error in
dmesg:

bic_scale=41          ACCEPT
bic_scale=214748364   ACCEPT
bic_scale=214748365   ACCEPT
bic_scale=2000000000  ACCEPT

Patched kernel -- 41 and the boundary 214748364 load, the two larger
values are rejected with -EINVAL:

bic_scale=41          ACCEPT
bic_scale=214748364   ACCEPT
bic_scale=214748365   REJECT
bic_scale=2000000000  REJECT

ROCCET messages in dmesg (pr_err_once prints only on first failure):
[   74.224027] TCP ROCCET: bic_scale must be between 1 and 214748364
[  697.583636] TCP ROCCET: bic_scale must be between 1 and 214748364
[  697.625307] TCP ROCCET: bic_scale must be between 1 and 214748364
[  710.303093] TCP ROCCET: bic_scale must be between 1 and 214748364
[  710.332436] TCP ROCCET: bic_scale must be between 1 and 214748364

pr_err_once latches per module load, so each failing load in the test
run logs one line. The boundary value 214748364 still loads because
214748364 * 10 = 2147483640 fits in int, matching the userspace harness
above.

#!/bin/sh
# Kernel-side test: actually load the tcp_roccet module to verify the
# bic_scale upper-bound check. Unlike harness (a pure userspace arithmetic
# simulation), this script must run as root on the target kernel.
#
# Usage:
#   sh test-module.sh             # just print the actual ACCEPT/REJECT
#   sh test-module.sh patched     # assert against "patched" expectations
#   sh test-module.sh unpatched   # assert against "unpatched" expectations
#   KO=/path/to/tcp_roccet.ko sh test-module.sh patched
#       # use a freshly built, not-yet-installed .ko (via insmod)
#
# Prerequisite: CONFIG_TCP_CONG_ROCCET=m and the module installed
# (make modules_install). If built-in (=y), use the kernel command line
# tcp_roccet.bic_scale=... instead; this script does not apply.
#
# Notes: bic_scale is a 0444 parameter, so it can only be set at load time
# and cannot be changed via sysfs afterwards; pr_err_once prints only on
# the first failure, so the verdict is based on the load return code.
set -e

MODE="${1:-report}"
KO="${KO:-}"
MOD=tcp_roccet

[ "$(id -u)" = 0 ] || { echo "Please run as root"; exit 1; }

if [ -z "$KO" ] && ! modinfo "$MOD" >/dev/null 2>&1; then
	echo "Module $MOD not found: need CONFIG_TCP_CONG_ROCCET=m and the" >&2
	echo "module installed, or point KO=/path/to/tcp_roccet.ko at a fresh .ko." >&2
	exit 1
fi

unload() {
	if lsmod | grep -q "^$MOD "; then
		rmmod "$MOD" || { echo "Cannot unload $MOD (in use?), aborting"; exit 1; }
	fi
}

load() {
	if [ -n "$KO" ]; then
		insmod "$KO" bic_scale="$1" 2>/dev/null
	else
		modprobe "$MOD" bic_scale="$1" 2>/dev/null
	fi
}

fail=0
for val in 41 214748364 214748365 2000000000; do
	unload
	if load "$val"; then
		got=ACCEPT
		unload
	else
		got=REJECT
	fi

	want=""
	case "$MODE" in
	patched)
		case "$val" in
		41|214748364) want=ACCEPT ;;
		*) want=REJECT ;;
		esac
		;;
	unpatched)
		want=ACCEPT
		;;
	esac

	if [ -n "$want" ]; then
		if [ "$got" = "$want" ]; then
			printf 'bic_scale=%-11s %s (expected %s)  PASS\n' "$val" "$got" "$want"
		else
			printf 'bic_scale=%-11s %s (expected %s)  FAIL\n' "$val" "$got" "$want"
			fail=1
		fi
	else
		printf 'bic_scale=%-11s %s\n' "$val" "$got"
	fi
done

echo
echo "ROCCET messages in dmesg (pr_err_once prints only on first failure):"
dmesg | grep -i roccet | tail -5 || true
exit "$fail"

