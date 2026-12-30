Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798615981;
	b=a3v/5188dKMdsQjvNUPOIbXsxKMgNNTJodj9m+PyWUeIBuiLtkT5UDjLuOrGkffSRSgP
	 LH/JcUOhPDQhPIpnbED6yybl+9W0SDJQmt+0hEsAjW8VAP3O24w1JPUU/XSOh9VkNC7Fd
	 FrAdhkrBUIjHhtBBaFvJETQAMWfkoq7iUz/QWqylAWGf4sTuivoTmJ5OAendexCOcp1oS
	 pKIjS7tmWMIqfKKYjgMIM7+EbMqsRRk3gxoMCVqyEX8OeTgMOWr13MdTUeNNjERoZQE/L
	 CunVodDHaKiwiG/BcG1qK++pXxTEgGHzhxsSDsEVGCEgUbRkL1gaBwsejbh1UkM5Ysw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798615981;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ur6DrWAU8lloyTjCjo00xEvcjs0oT9OzPMM6Jzjj34o=;
	b=RV13PtOZJRq0sLmSIPc5nMsx67MGFNRU5wg5g8BtcDJQQThBkv/NPKlgD5yECwzEitr8
	 RhXYbv4uNaqvZrY/bk0I8PmZ9GzMcv2oFI/PdQuKjlfY3jtHgEyDAC6DF0YVNVZF/yUmm
	 QbFICHs/PBj7w0YDTbeFYThdJSCfJW8wpkV2NRvu9id37dKWR11TgU0ghmTwdM+SVSKeD
	 BAo5wNENPE2Tl47qzhXCw08R6uSOYVSbkkG8GYRF/mn5hkCQ2sBxfPUiTi0IL/HGH0jDq
	 /orSVouvNydZfysgu2O3RaNanCmAjQvNYUK8j4M1AYE3kaW+94vH1PaSvFrde49t6mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hTCrloUf;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3879606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 07:33:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3879606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hTCrloUf
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3bcb13eb3a3so938797a91.0
        for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 23:33:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798615980; x=1799220780; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ur6DrWAU8lloyTjCjo00xEvcjs0oT9OzPMM6Jzjj34o=;
        b=hTCrloUfAdVI4mFeAj3fnUjmoa2ofcsKXHzhd05G2HWNZO3zXRN/zDr9UBjK+TnWan
         RiqW5GActuTMekY0GywUUXZ9E72t1CLVe1QVKf+EG2kdgQsnp8XJ9GgtDCkmDn/88C/M
         I8PBtuhdt+vhtR16QRamEhaq/SSG2J5IrJB6HwVSibALYwHeoTTVC+IV1IJ796tJDpgv
         R+uY7nmGp4UaIHZYdRx6ahm9xRTpXNo+iPKH70F6raTQhquLS9FzFHuPlUda/qLXgkwt
         gf4PTNfkanLEGISc61J3NyNgBoUdaUsPPWPJAmjDJKk4sy/+VAWkmaxl6DtFIG7I3c01
         APhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798615980; x=1799220780;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ur6DrWAU8lloyTjCjo00xEvcjs0oT9OzPMM6Jzjj34o=;
        b=QXe1mYbpOInNlDR9SSvTDYd72vjW9SUHJK9oOw9QNDZ8mn5+ZErD6O2SA4d1d1t7S9
         0xy8ZdK0F2TNurRCP1lLkFtJHo7Yg3uN8zmDotCxrUbd+VLWGKTcR8REJEM9Qd+EEYcG
         SxiHbu/gug0INHxvXKW1W3QHx7EW+jAj7Xtmb4TMRX21BzAt869u9lBRSKiYpK6Rmm/G
         G2lZng6Rjfl4LYhyNrjwtMaipHOWbo251nXe0v0AzUaWOuRoHPASAlCOiU61BDPIlrDb
         YjSPSdlc2mQCDeAURVnKLo8VNPRsQaNWVqu+TBbMbLIAhhZdyfEULnrp+VeLuwiFEo4X
         /hlg==
X-Forwarded-Encrypted: i=1; AL+hErHh41/doGfRItsydo0HSmec2JFpPpUQn1CvgyPFGHAEzRaBOzH7Pmhzc+8TuR358TpX8nbLrdM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFv6IaPtbluM9w2HXZHUuMQ9rrtdlu40xeKBhuBLislA+DhxqlW
	d0+WFjvQp+1xXrI1tOpW9TAOEVz5tYLXBA6mxqYkCiBpG8IzbfsO5ntV
X-Gm-Gg: AZFdTZeWGnTSTmQh5H3qZqXk28+Bvdqc8G7i9yTsMjGO0bOgFjwB5lE87H6nAs0Gb+T
	BhheLTJ7IayPQkrU3oOL8tBvCwTk8HCvCd+L/fxGtW3lJ7uK2Go89Uxk+cAxCZEAYqn7BtwE8AV
	fqmBvi0/nPDKee/stIfC+K0+ju5gpYYdF5oYxt4x1g1a2CdB9M/1SxjCeuBa6Z2FAlkVEq3CvIW
	cz8GHJThvXLlNfba+fctupLuV0Fa0RC+6Abh0LK8mh7NO9KyunU3WKauSZih4Rkg1Z3gbG7zEx/
	9dE1srsUfsu1GqzVuvNFzI4POg14Vm7dJvr2KgD+BkoHMF/BBkj0lgXKhxKg5SiDCPZhv9m6M9l
	6yOxyCycjI+tvT1MNl6gL2GfQwDTf1cTJ7HBfIjOREkWRnqijQATD3qKiEfqulIKQR4i77FiHjl
	+RNLfM5Pah5IS2y/8X6D8Y3/ukaYlfyfNyHkSUqqdmOKjSGQ22AUQLvLK6oZhB9RnVX7YS4ByM+
	KOfo7Qj4Hq1DWgDW1F8JCvVa7VXRLZGtHAC7sUMCWplYuvfuE0QU7jkUQ+lj0+qXlPI16KeoTNc
	LnvvsO3ZMm4s22voDj3G5be/phfXUcpwH046jPvhaneBH+TQfDRl6dL78aHc1GkarJ+f2LDSUtY
	cAVRMd1IcvhxMunSphYcgRyk=
X-Received: by 2002:a17:90b:1d03:b0:3bb:f120:3e1d with SMTP id 98e67ed59e1d1-3bbf1204e15mr16677086a91.15.1798615979802;
        Tue, 29 Dec 2026 23:32:59 -0800 (PST)
Received: from LDYT9Q2G2M ([2a09:bac5:cad0:3705::57b:1d])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7c841951sm51345725a91.14.2026.12.29.23.32.47
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 29 Dec 2026 23:32:59 -0800 (PST)
From: Zhiqi Zhang <zhiqizhangg@gmail.com>
To: Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	netdev@vger.kernel.org
Cc: Xuanqiang Luo <xuanqiang.luo@linux.dev>,
	Victor Nogueira <victor@mojatatu.com>,
	Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	Zhiqi Zhang <zhiqizhangg@gmail.com>
Subject: [PATCH net v4 0/3] net/sched: cbs: update all instances on link changes
Date: Wed, 30 Dec 2026 15:32:36 +0800
Message-ID: <cover.1798609869.git.zhiqizhangg@gmail.com>
X-Mailer: git-send-email 2.54.0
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

This series fixes two bugs in software CBS shaping and adds a Python
kselftest covering link-change notifications.

Patch 1 fixes a pre-existing 32-bit multiplication overflow in
cbs_dequeue_soft() (len * NSEC_PER_SEC) reported by Sashiko on v3. On
32-bit kernels the overflow collapses the estimated packet transmission
time and prevents the new selftest from distinguishing stale and
refreshed port rates.

Patch 2 fixes cbs_dev_notifier() to update every CBS instance attached to
the notified device under RTNL, matching via qdisc_dev(q->watchdog.qdisc)
so a noop_qdisc child fallback is not skipped. The code is unchanged from
v3 and now carries Victor Nogueira's Reviewed-by.

Patch 3 replaces the 518-line C selftest from v3 with a 306-line Python
selftest (cbs_notifier.py) using tools/testing/selftests/net/lib/py/,
addressing the v3 review feedback.

Changes in v4:
- Add patch 1 fixing the 32-bit len * NSEC_PER_SEC overflow in
  cbs_dequeue_soft() identified by Sashiko on v3.
- Carry Victor Nogueira's Reviewed-by on patch 2 (no code changes).
- Rewrite the selftest in Python using lib/py (from 518 lines of C down
  to 306 lines of Python) per Jakub Kicinski's feedback, switching from
  TEST_GEN_PROGS + .gitignore to TEST_PROGS.
- Address Xuanqiang Luo's and Sashiko's v3 selftest feedback: support
  KSFT_MACHINE_SLOW=yes with widened throughput/ratio bounds and an
  explicit upper bound on notified rates; record t0 immediately before
  sending frames so reader scheduling delays cannot compress the window;
  create the unrelated control instance between band 1 and band 2 so
  cbs_list traversal skips non-matching entries both before and after a
  match; skip when high-resolution timers (clock_getres), root
  privileges, ip/tc/ethtool, network namespaces, /dev/net/tun, AF_PACKET,
  or prio/cbs qdiscs are unavailable.
- Wait symmetrically on IFF_RUNNING for both carrier off and carrier on,
  use ExitStack so TAP/RTNL fds close before NetNS deletion, and bound
  sender shutdown with a socket timeout and stop Event.

Changes in v3:
- Match qdisc_dev(q->watchdog.qdisc), as suggested by Victor after
  reviewing Sashiko's report about the noop_qdisc fallback in
  cbs_graft().
- Carry Xuanqiang's Reviewed-by for the notifier patch.
- Move cbs_notifier into TEST_GEN_PROGS and add it to .gitignore.
- Require both refreshed rates to be within 20% of 50 Mbit/s, in
  addition to the notified/refreshed comparison.
- Report runtime errors and timeouts as FAIL and distinguish missing
  prerequisites as SKIP.
- Include discovery and validation details in the notifier patch.

Changes in v2:
- Drop cbs_list_lock; init, destroy and notifier traversal hold RTNL.
- Keep cbs_set_port_rate() and add cbs_get_port_rate() for the notifier.
- Use a 12-character Fixes hash and remove the redundant debug cast.
- Add the CBS notifier selftest.

Previous versions:
v3: https://lore.kernel.org/netdev/cover.1798346362.git.zhiqizhangg@gmail.com/
v2: https://lore.kernel.org/netdev/cover.1798096720.git.zhiqizhangg@gmail.com/
v1: https://lore.kernel.org/netdev/20261223044948.5912-1-zhiqizhangg@gmail.com/

Testing:
- ARCH=arm CROSS_COMPILE=arm-linux-gnueabihf- W=1 net/sched/sch_cbs.o:
  0 warnings; objdump confirms cbs_dequeue_soft() uses 64-bit umull
  before div64_s64() instead of truncating 32-bit mul + asr. No 32-bit
  runtime boot test was performed.
- arm64 W=1 Image and allmodconfig net/sched/sch_cbs.o: 0 warnings.
- pylint --rcfile=.pylintrc tools/testing/selftests/net/cbs_notifier.py:
  10.00/10. ruff check: All checks passed. emit_tests lists
  net:cbs_notifier.py. checkpatch.pl --strict --max-line-length=80:
  0 errors on all 3 patches (shallow-clone Unknown commit id warnings on
  patches 1/2 and MAINTAINERS notice on patch 3).
- arm64 QEMU (9 cases against the same final initramfs):
  - baseline (unpatched net base c7e9456f54e0): FAIL (exit 1,
    pass:0 fail:2); NETDEV_UP band 1/2 8.598/49.789 Mbit/s (refreshed
    49.518/49.861), NETDEV_CHANGE band 1/2 8.579/49.682 Mbit/s
    (refreshed 49.730/49.846), control 4.964-4.988 Mbit/s.
  - fixed (base + patches 1-2): PASS (exit 0, pass:2 fail:0);
    NETDEV_UP band 1/2 49.721/49.863 Mbit/s (refreshed 49.753/49.821),
    NETDEV_CHANGE band 1/2 49.716/49.793 Mbit/s (refreshed 49.737/49.761),
    control 4.964-4.991 Mbit/s.
  - slow (KSFT_MACHINE_SLOW=yes): PASS (exit 0, pass:2 fail:0).
  - highres_off, missing_cbs, missing_tun, nonroot: SKIP (exit 0,
    skip:2 each).
  - stale_speed, command_failure: FAIL (exit 1, pass:0 fail:2 each).

Zhiqi Zhang (3):
  net/sched: cbs: fix 32-bit overflow in packet transmission time
  net/sched: cbs: update all instances on link changes
  selftests: net: add CBS link change notifier test

 net/sched/sch_cbs.c                         |  48 +--
 tools/testing/selftests/net/Makefile        |   1 +
 tools/testing/selftests/net/cbs_notifier.py | 306 ++++++++++++++++++++
 tools/testing/selftests/net/config          |   1 +
 4 files changed, 335 insertions(+), 21 deletions(-)
 create mode 100755 tools/testing/selftests/net/cbs_notifier.py

-- 
2.54.0 (Apple Git-157)
