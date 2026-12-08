Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796751200;
	b=tJhPwpNbXGaHKvAppZYVuxdQgdJ+sA0/uDgRRAOhtDgyqhZUlj1EDTCLNp77LfJM+UVv
	 LDaiEnmnW4R0sfFnraF/BCruRFOQbwcaG5ixsgkNxfspldvJtg2TMIbEP/PkmhyJJeUP2
	 QQFgpZZj3ozaTjy6tDxFRSyko7gkY1VAqWsoBtqBA7K/EzZzDFdAHvV4GchUbmhV6DBWk
	 vCLl6qMX5eXIjz9kyEj/YbrZyCE1KdjbFe8pTF0Hxh5s8cGkn6/odbD9k+Mhlh7O85VpI
	 35c9rmbYn/amTkZAFh+lZwMi5P7DX04vJnqLI2rgOoB2Q9C8T9tC2pBm4EPKeNnT1og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751200;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=kq37r0r9HY7W/embhejIl0s4sCes7LMrab8QF/lF7ek=;
	b=CcVS4QzMNCc4YYPRrA3iuHMcOBC1OIJ6NXLvDQyIzi1iRtV0lmGdI4Uw/JnoGD7QU3gg
	 J30TwBE8depsk686oCF7ZeerNTGZrpclQebDrug3s+Wu5LKDFIMYzJjGPI0OhDtbs+sP0
	 I2WBcQFK1tnctZaM05SBGZMwrMCTonZmQJ3s2J6T25JaW31+tHq1WZtM5ZKq2Hhi2aLMu
	 GF6GJXwc9dnL5yqxiV1pzt/CBUXC9M6+nLqeUSBx7Ac3oXfZ0V3B+wRr7Mh5TZh6BRAym
	 PJ36RZN74dgAhmJVVo5WoiiD57czSscX+4/A5PSWHUcUS4yoElEb4/SEZnljryBrkNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="OW4h72/s";
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8646606A31D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 17:33:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8646606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OW4h72/s
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8e0bcaeed37so60615b3a.0
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 09:33:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796751199; x=1797355999; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kq37r0r9HY7W/embhejIl0s4sCes7LMrab8QF/lF7ek=;
        b=OW4h72/sccpf6TmMp0JKFz4lVnXoYNpIu/+IU6gOExJ+K+x84JX3SaTixFuzswDbY2
         cCqWGNNrnj/Znw6hhWxjlh8SnjSb3AR2MHUVVqmxeU+EFlpaultQuq0VONgChKjcznYA
         i9kMroDVN1MgjB5QN+SCxh/SzBI1qSQhOGrBUljzwplYEmOYq2KD96ZxsCAfz8K9DqYH
         i+meiyCFrQu3gKUFKygYoo4K7CfKNTFv4CWoqxQpHDBG6dbpWsY/n6syo3PO3kO02vbS
         8BoASqNxtsimKG1eACajtMWUrtJvDZGmXDYCaN1RCK+fOq8wQfd1kw1fx0dnNr9SuVax
         t5dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796751199; x=1797355999;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kq37r0r9HY7W/embhejIl0s4sCes7LMrab8QF/lF7ek=;
        b=l7NWvBSGUaS64IXIDbrOZldGFWF2IsW/jwXWFWAl75Zwj0vW8e3UDywf43c5qlOTNG
         pOr7fXyzex72Cmie4OCAk/VP2+agJCo9fQauwjT+YEIp2NsX6oaklHyiycgn7gCjG49N
         s+YTwcdaOMHJRL3QRvNnW7vxV+kKOkjW+xG9bQGtTmOhLN8WS9AmxYTKC5/QfNpQK0JY
         SR0cQeV4J/9X4vWHDfBnG2CFU8yd/TNGiaaUBpMlciyOZ8F5A/LmecZH1l8esxIcqifl
         EPZDECE6+hv+s2SH7gPYIBiQA/mjk805J6YSghhwZyImB/2DDxIVeXkg//e0zYki08i9
         02bQ==
X-Gm-Message-State: APuU4Z/qJUJCpQG2XV+VCyeoezYgJHZhJ7RnwHmD8jQ+NrP/6uef2k8u
	YjMjsAQipjF+GwJRRPVmBvA/iyBQfohmhf+GqrII/rKLFyk9SBum2cJvtxzTZXFU97fFEg==
X-Gm-Gg: AZFdTZe2hdNs21GWOS+Mk8JTJhuorxIkLE6CssoTbBBm4fyFBfYlyIF8NrDmks5HhUs
	ceeyaOLNOaY0XTemzpq9NZwwZEvtgdaQ/6EsW2w7pA23VH5+IPkh6cWGVOyO0oFGIJv9ZhRTNOR
	z9uAigdRF7tYXOrJtSeVlb2BcKDhMUisqjbeonv0mCB2iexKWWpVmDvx+dLShHbB17b74Cpnwm9
	pEv+kVo9KWCkPbuVSk0BVHfTRbWVdwIxvrut57k06mFsOLBiAV+zLr0jloV7ZUP+A90HdHUlUL2
	3HEO/bKDTmFSydE3jkkij8d0YxO9v5LdT71OP9G1JuFTEY1HU0U5NcXWBkgfyHk2VqWzLE3Hn8+
	dO2UrRy2mIpPr3awTgS5YRE/kqQhEuO+8XYm+SUyVW9/YJFzdANHOo5rtZ0i+WUS7GJuT50wOcu
	e4Tet3TOe8+iQyEdxaw3ytN7PT8xD3q5kiyL7g7HwzT1KLpsBhHZEaMzcMhEVPiIdOgUwXWUQbX
	gGQuJLLWHjUc0sNrAYCGJa3Am25smO3/ApuOZuZIeJZF+y1WsjqBAzrjg+xfY9xG68awAIvA4Bt
	elNdgmjTc5xppXsCkiGi+PN/Yd0dOZQ/+9DB1AEHSVxCYbLmiyGvCMUBf7zVsVlKlsF6h8dvboN
	JC/OJi4CVqHD2BXDA4yf2tTqq3U4up/N6J+zeZhM0Vjjn6SEh
X-Received: by 2002:a05:6a00:f0e:b0:8e4:bdfa:20ef with SMTP id d2e1a72fcca58-8e4ff9cf367mr220048b3a.38.1796751198964;
        Tue, 08 Dec 2026 09:33:18 -0800 (PST)
Received: from knomputer.. ([2401:4900:8f55:f867:a096:b84a:16e6:b883])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fbe8aebfsm121579b3a.32.2026.12.08.09.33.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:33:18 -0800 (PST)
From: Anant Garg <anantxgarg@gmail.com>
To: netdev@vger.kernel.org
Cc: john.fastabend@gmail.com,
	kuba@kernel.org,
	sd@queasysnail.net,
	davem@davemloft.net,
	edumazet@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org
Subject: [PATCH net v2 0/2] net/tls: fix offload state handling on device shutdown
Date: Tue,  8 Dec 2026 23:01:11 +0530
Message-ID: <20261208173113.144471-1-anantxgarg@gmail.com>
X-Mailer: git-send-email 2.43.0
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

This series fixes two problems in kTLS device shutdown. Patch 1
publishes the offload mode and TX validator while device_offload_lock
still excludes NETDEV_DOWN. Patch 2 uses that mode to install the TX
fallback only on sockets that actually offload TX.

Simon Horman requested the split in his December 8 review. The combined
code change is identical to v1. As requested by the netdev bot, each
commit now records that the issue was found during an LLM-assisted code
audit and checked by manual code inspection. Codex helped split the
patch, review the mlx5 paths and prepare the v2 changelogs.

Source inspection confirms that shutdown can skip tls_dev_del() after
a successful add. The mlx5 RX delete path releases driver resources
and synchronizes with work that uses a saved socket pointer. The mlx5
use-after-free described in v1 remains unconfirmed.

For stable, please apply patch 1 before patch 2. The TX mode check in
patch 2 relies on the publication ordering in patch 1. Both patches
carry a stable Cc.

Built net/tls/ at each commit with W=1, CONFIG_KASAN=y and
CONFIG_PROVE_LOCKING=y, with CONFIG_TLS_DEVICE enabled and disabled
in separate builds. All 965 tools/testing/selftests/net/tls tests
passed in QEMU/KVM on the two-patch kernel with CONFIG_TLS_DEVICE=y.
There were no failures or skips.

Hardware validation was limited to source inspection. No TLS offload
NIC was available to exercise the driver callbacks during NETDEV_DOWN.

v1 is archived at
https://lore.kernel.org/netdev/20261128084137.94590-1-anantxgarg@gmail.com/

Anant Garg (2):
  net/tls: publish offload state inside device_offload_lock
  net/tls: don't use the TX software fallback for RX-only sockets

 net/tls/tls_device.c | 10 +++++++---
 net/tls/tls_main.c   | 11 ++---------
 2 files changed, 9 insertions(+), 12 deletions(-)


base-commit: 06fe740f7becfac128bb83c66326184e2c5ffa93
-- 
2.43.0

