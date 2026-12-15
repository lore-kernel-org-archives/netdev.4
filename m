Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797365552;
	b=wI2uWPEGx2s+A3MQcjTmskEyclonajs0tJOO4IX2/biuq754gAKfQ56EY4u6TV1Jdu1A
	 QlpzVJsCrsTPhXfvYnTCJmJ4IVxQOax73UXpnD/SgLK2DWDOzknUrfpEgsLWP6fmbWXtd
	 akKWnRqzJL51Yipb4Ue/NLDmQYa0z6mqZDHxaxQOv4LA+1MdSU87CyhznmoDDCO8qOQkg
	 VaNgcbMIECtaqPdPnkt+wXj1TWnjH2Y2pNPdLBNYLnYfzDBPbPCHWrvcTKLITv4dKi2dR
	 VeSq/qJYvLdzor2+mWIyTLY1rdDtAE0gzvhAA74w8eWOxsV8axR1vF0MLsjzn1SaEvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797365552;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=blSigdrvN1daEYB/dI2rq/bNmcP7ogBvKThT/4vyvkY=;
	b=XbJCKxnTihE6nlFuc6LrEpvbxA9WY1rSxiXGT6DZ7fydUKMXRJx+RNBmsOLqG5bnPBKc
	 u0qZPgQvFfiveeJnY8E4NO8gjK+mXoOQwelrPzQ911E+O9kMmOL9/dWeE22zv3XOy3cc5
	 XUnDxy+QYW/2wEUqnMf5FnH4ULgpPoKUp9KrLiTN2DucaY+LTHkUgQZdjxpnDt9yodHJX
	 tudNdAxGwOQQOvJ/V1iulua+aBHNR87XQ7sTA/55ApTngMqXe0lElwIGRBaw2yE5R2NIl
	 ae5sY0/FyCpIAclybeKNao+kXSTuvXle7ct1REQAjAp8QCF8V1v9lxtZH+Ig1p/j+WA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ikotaslabs.com;
	spf=pass smtp.mailfrom=ikotaslabs.com;
	dkim=pass header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=VzhRh2PU;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 744D7606A31D
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 20:12:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 744D7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=VzhRh2PU
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-ce1b324c772so627220a12.2
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 12:12:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ikotaslabs.com; s=google; t=1797365551; x=1797970351; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=blSigdrvN1daEYB/dI2rq/bNmcP7ogBvKThT/4vyvkY=;
        b=VzhRh2PUSlnXXBe3YRQzRsN5/Xm8sOe4SWybd86nNbFOtq0EHtSFjgNplX7QOdhG4L
         OYuTXx96OQzcGE1wPjfqfic0TEfC4/YgvVhWOS52/qJiFvMvCpsXA6keJ9f0qrq4rsEb
         GsnBgzdZHK3lT6siWR4a6L2tsh3ToiVvt6Z7qKugDeCGylTruPDs6opKgsk2ma+PI+QI
         HXZdFbD7haPcK3dzk3moSb3NKFWspfdupJeYl8qZ/weYJUFSMo34ian/VRmXTStuZAhe
         BS/Fy08irrxv5vBCBw6IL5TdM1tTUJTavWF3OSBl/JS5ayekYjyBWQvfyslGTT1vHSL9
         KfYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797365551; x=1797970351;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=blSigdrvN1daEYB/dI2rq/bNmcP7ogBvKThT/4vyvkY=;
        b=LbwgkpmxSM443YuyiaTzPSuosHaDchAIJUpz9jW+F3x2GBjNjUFZaHohOAahdks0nD
         eWsxcEsguFWxBQbwaMlesUQ+5Be/LKEz6ucbshyDFEHMbf6Ucc7H3MiDU2b5eDMrSOXD
         2xcs5R3Nzk19kNJT23+9YYKyHBnMls+gXYZlmiT/w0oMN2IGIa3d5Lep2Jn5M2F19BMd
         /KbXNh7fgSisRcmbcjPI8/6WsE4adT5mztrBC8PzTid/zBPx2z5XxfeVbvuQU3hrBzUT
         tgzZO8UTOvLqaH/Sbo7gPLomzPFqACslY4cDGMVKESB8fPZFKRO7/HqP/LJQH86aVl82
         8TzA==
X-Forwarded-Encrypted: i=1; AL+hErEiLZ/VLrJAvp/2BI75QEk5M2wm93i1R8TyjSSLD3knEilKjnRLq0KZ9msF9pasXaV1epL423s=@vger.kernel.org
X-Gm-Message-State: AB4q+uF2RZywnmSGGowHI/YucKh9KjAFcjqqBRDOOQTrXfUy8TkPlbu8
	aHhnkZhY93Vt6CmOG4HZa3urSyhdeJqFxjR0K5ijKdXyPJ4ASj6xeA8sdyjFXOfQQUHSrD72EZZ
	UGJOjeOSF
X-Gm-Gg: AZFdTZetvEPIPwklUL6QrNRv2MvAnMju2ChaHz1c2dSSEMJmM2b1zW1Gat5r6cv2RD1
	NMA2Gp6qVOd5MWkjrhqLv0Ro2Evn9WIafjWuqWPMMkYqwRXObV+JbpRYxWsMjmwn/7OKkhl9E4+
	tvYST9Oj4j+2JVuJtKSjtiC9Ago6VOElnr94ZBCPlJ3VuIuHy+kSJL6bHjLQFhLyHKdrpnFY/Ub
	MhODEM+f0gYXQPJ8DPEZc5y1JuCBQWvVIc155hAn3Bu+LBKSj6rS3TGibl4zdd3FDGk+Ul9rZwU
	qT96y9qT5sLXmIfHqqPTm4H34gbknyKgQ1a1y37tN68zUebJGPAPYQLzw4BkEes5MOBKodViC13
	cNy4RZqAbPgP6vXPZo+Pcz+MU/WMDR6/EJdV87hFZmGBjIldmzf8f1O8WQQvGk7y9Lkjs5jVdE0
	JeWsjoaCuQXcLmNMLEoKzkOZ+bAVdmJ4TZ1EroBDrqV7vTLqhr82Rr4Mm2s+3NQ+8G4VYq42ZYG
	8lxYm8Gu0Ikkqu/lHOJI4YFE3SjRV2kNtUWC4ZYUxs1krP2zkfKyNHXFG3uzdYCtP95C9MrVe/U
	xCx0wL0aWplOfNb39MrlnK2Rw6/L0SDxkst951hIfoHHru4Y5zwJ225oRjPpYp2hr/k2vvm/8EK
	6Qh9O8J3utYIjY1GK7ah1idfMAtSjhd1PEvBbPqNweWQjLmzRrKzl7gUAtVWUSOR40R3UU4jYLH
	Y53D6vCFf/sl/hgFt36M4DaATKAtgbgdHT
X-Received: by 2002:a05:6a20:7487:b0:3e2:78cf:8882 with SMTP id adf61e73a8af0-4282feffc43mr447274637.25.1797365550650;
        Tue, 15 Dec 2026 12:12:30 -0800 (PST)
Received: from gx81.localdomain ([240b:11:99c0:1c00:9e6b:ff:fe84:e26e])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3da589ae3sm268413a12.0.2026.12.15.12.12.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 12:12:30 -0800 (PST)
From: Ryosuke Iwahashi <ryosuke@ikotaslabs.com>
To: sgarzare@redhat.com
Cc: bobbyeshleman@meta.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	virtualization@lists.linux.dev,
	netdev@vger.kernel.org,
	arseny.krasnov@kaspersky.com,
	yudai@ikotaslabs.com,
	satoki@ikotaslabs.com
Subject: [PATCH net v2 0/3] vsock: fix receive queue counts above INT_MAX
Date: Wed, 16 Dec 2026 05:11:40 +0900
Message-ID: <20261215201143.1215653-1-ryosuke@ikotaslabs.com>
X-Mailer: git-send-email 2.56.0
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Virtio stream sockets can queue more than INT_MAX bytes, but the
receive wait path and SIOCINQ narrow the count to int. Fix both and add
a default vsock_test case. This series replaces the separately posted
STREAM fix and the earlier two-patch SIOCINQ/test series.

In a 6 GiB x86-64 QEMU/KVM guest on net 8c702ac3974b, the test passed
with both fixes. With just the SIOCINQ fix, MSG_PEEK failed. With just
the STREAM fix, SIOCINQ reported a negative count. Both sides skipped
the test with --peer-cid 3 in the same guest.

In a diagnostic build, adding a 25 ms delay after each send in the first
32 MiB caused the v1 test to time out. The revised test passed with the
same delay.

Codex assisted with implementation, VM testing and editing. Claude Fable
5.2 drafted the v2 descriptions from the changes and test results.

Changes in v2
- Include the previously separate STREAM fix before the SIOCINQ fix.
  The code in both fixes is unchanged.
- Name both prerequisites in the regression test commit.
- Skip the test for non-local peer CIDs.
- Send progress updates during slow batches.

Previous postings
https://lore.kernel.org/netdev/CAN2NGG68dKx9L5sezmDhBNizJVAMGUPEnY0S78---NLRa-frUA@mail.gmail.com/
https://lore.kernel.org/netdev/cover.1796693971.git.ryosuke@ikotaslabs.com/

 net/vmw_vsock/af_vsock.c                     |   6 +-
 tools/testing/vsock/Makefile                 |   2 +-
 tools/testing/vsock/util.c                   |   5 +
 tools/testing/vsock/util.h                   |   2 +
 tools/testing/vsock/vsock_test.c             |   5 +
 tools/testing/vsock/vsock_test_large_queue.c | 398 +++++++++++++++++++
 tools/testing/vsock/vsock_test_large_queue.h |  11 +
 7 files changed, 425 insertions(+), 4 deletions(-)
 create mode 100644 tools/testing/vsock/vsock_test_large_queue.c
 create mode 100644 tools/testing/vsock/vsock_test_large_queue.h
