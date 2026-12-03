Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796282120;
	b=J/rgLa6J9xUviKWmPQZ8JuWf48DzjPyL7eEiWSQlc4Uu/iKklBC54kZJhuSuev1O1fM6
	 eILRJ8JDZKCDCbA6WVCxe3Dt812hHUXzvsD2hDTSsfKXi9bw3YMEMHzubC783LoRoJwcv
	 mZz6rR7Qai9J5RTxQMEUx4qt8sUGIKOgWbbCU2ZsKRJ2e0jFkEsRajaqX/RV3d7Uncp00
	 v3mjNJ5KNAPHqgbdnKi/7QLajR0iooVc/V4GbhvkJ9OdbKEYjpTLuI7tOKGUElg+IsxMs
	 ruL+VGolJLE8FDYuJX3/vl0cmz+93y2q5yh9OG3/wCX/9czF9Z7LYQ7U/dZpWQoCiLg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796282120;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=4c7Mr/cx8vB8LFC0nU8jPl4Rta6IB3wnTp825IBHo+E=;
	b=vEx2T92FWOKapWueq1e8qgM+zDnsRzYRQtuM/hfdJwnCesyAglnNxIxx2AIQlowgkvjp
	 0za0UE2VttZOAT0i5Db1LQLrnaU6RY0Lm2iw9hh2IM0yvhuuD/dbt8DmReS4ANcQQmswp
	 lzTsmiWJhjedVEO+guu91/tl/GRbCfBblT9eWfv50AoDEvoBwZ69xldgDZMI2rx1dzENy
	 k+zvESkK9o/u8aECROtbt88v2C/AQLE5/MqIQCRutBVRWZrgdp38Esvzi1v7j94Y5Y8Ss
	 eM2rjM47hAQExRmwSkpnJNaBiuh/Cpp0SxWSVLvO1WsZHPklJDqvRalwJ1jzbWc3eVw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L+9YznAa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.178
Received: from mail-lj1-f178.google.com (mail-lj1-f178.google.com [209.85.208.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A281606A32D
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 07:15:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A281606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L+9YznAa
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3adfcafaabbso138564071fa.3
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 23:15:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796282119; cv=none;
        d=google.com; s=arc-20260327;
        b=BMgzj7FXR/gSlminCvGgre8TLkd0OJEiPCR4D3GhAvNZwj0dIpmjqCY5MfO+avqvP4
         9HxXAe3ZRaS0dKtaeCDG9r77X1d7rHXql9mWAHPjs4QIOJ2L0saSqQP3Z56vj+YlOgmz
         EA2XNOerc4AA3h6P5xrOOixgBAYASBlQzBXlIIdA6pkWCkyhMFuG2kXlXCWyua7p/KzQ
         tltsSoir4BG0pIu7EKfkxfeSPG/O6l6nYD7YnJ81Eg4sOV5FE6ZvQSBV52KYU5eZn51l
         6IuAaEGYA5ztD8mdU2Y70P0xXuJN1YOTu6Gk36KtGEWUea5W3LILqOImSwRPwebBuZwK
         jmvA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=4c7Mr/cx8vB8LFC0nU8jPl4Rta6IB3wnTp825IBHo+E=;
        fh=k+Loj7F6V8Q4VjoJ/r+kKeUJp9eZHQqTSGtQnr86kSM=;
        b=L0wDOj9piXoLFUnPxOSxNbAn6AQX9oyj8c+3mMIq1m7D12a5K8qeWSPC08osXlHphB
         WSNfgcGOpASWdcpuVxSchycu4VI15zWsygAXiRCTpz4sUIF9MAKOJr6QecoAdm3ZkcF/
         1VEhylRzxhfa8e9vYu8ZQcfCYGkX3Wvwb8kZ5eEtgYGMNOEqQAJOo6GMMF02qjJtUCkp
         sJDRKR5nwMPQCeKGWqYdeCWR9rLuXSYlfmN7Qzzh6vqCaD8EMwuVKeT09YILka77qe7c
         Ck8ptCX3dhznNA1JUfsvUZ+R9GCyikN0OP2m7ioE+9ldt0pg4dxNsXa04vTOc10FYVAx
         TwxA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796282119; x=1796886919; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4c7Mr/cx8vB8LFC0nU8jPl4Rta6IB3wnTp825IBHo+E=;
        b=L+9YznAa4EIVk+1Di2VuBuybwwM+gGFWuOYSkngV9WG8R9v1GB9AupiCy+l5bKi3ZP
         dnjSyOlfkVj+Y98zYYJ6Q5rfZa4FLSB/Zr8lmGEZ9l6IoUwQd/eFWOt3tNQrFHL5hecn
         tO+RhmLpCyvKqOCVKEMkSi34m1dY43IJVIwklnXPcRv0UhJu9ksQDYYxBPJWVfNarkVA
         hJU63a89Cqy7C4eUbFQUcrQuqr83d/C/SLkIwa2TwuJb71aLYkmjpm97MGgbmqhj76j6
         VsFwWEZa0KWr+fL2/yYcr9v8X80W8is7ioRAz4Co2Is+i8eKGNHIa/iOQXfpBHJ5cZvB
         HEqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796282119; x=1796886919;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4c7Mr/cx8vB8LFC0nU8jPl4Rta6IB3wnTp825IBHo+E=;
        b=f4nK8fYgIhafTD/0/Sb21i9vyZIcmfSWDHAI+Mqa+FHTe0uApjExnbXGb9SZdczCEJ
         +HhLYkDmFj73XBJYRBQT42H3tNbrBBnVeFJvxsY9RXlSZcttWolDu2or9KLTNNQNIgCp
         +HwyKA8b9A53SOXuHz5aYKULxSE2V0AB1PxAESBwWnuTdIGzpiThYXrK1rgUmhd8oo5k
         mMNtTlfGuTOm0R6mg9rHfkl65x4RsQa5YWvoP7PMRGBu/G2CpdwOI9H4E0qBOxtboK/Y
         Fr32Fvcc+kM7uKsKjgo5sdX+ZzI2LqvJVi5YVX00W4R9FIYcf3oNtW6UcRJzmNaKoL1F
         7g3g==
X-Forwarded-Encrypted: i=1; AL+hErHBgdeG/+sML+ylOUynPM/NO0H2Snr40+beQmpFjd7Ro+hs6M88gJMKi4I9/HBMUPmKIuBSTA4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/qDt4vdv8zf/zAAQfOJMT3VoLrftDdUx6oybVc2K960vYuGCfR
	mdfJsYC/5fQN7J5w33I0P8vuhhpbqC4kCd05oNrn69qymQVtQiaRO/jpIKG3s7jBSVWwIvsKRW9
	mtKf18XnGyI3B6W9sMRI1AIqE80vdB3A=
X-Gm-Gg: AZFdTZcvVDNAYEwULF+IA/Rzm75ICMfP+CtW7Btpl7Il2R28J2hw9uyu4sYc1r5MIio
	8QBt5M7gT7pqAs5LO6L1OQ3+qA6oHiQ+v/wMnNpmQyWSU8hz3iOPaFOTCs9o5qLND7z0452DhVd
	aWcjfPnXIajds37exfiv7JD3ygCJlAd1ByrUsdZvJ13Z8BC9jTNER1TSCGhNiSPHDcnu9QG8T6C
	v0KmWBRwh9y5thr0358SeShxgoPRHW+tZM79g/VLcxWcqIHi+dgSZKaAXuBVv09nPG547W43hMj
	5ZzoXQv0m4TZpWqflxNCPd6/iCGg+6sr69NzJHl2KWdbhcK0B/yoGcLLpGQw9mYvIM48ik4hhet
	t0SmQ0hV44WfUi4sHdQnMz1pK6aT5lQ8FizMjb7LhoP275H01oYPY/bcBWtUcotGyTEbzWz3cV0
	yNtJlniGsNGU4+frRog5OtjtEC+uvpveXBO4k1Z04sAfRbZhH7EJ23vZVyH4wr6bWtORRRgi2DK
	CbdSzbklKPiIWaA5ArM5UQ=
X-Received: by 2002:a05:651c:2214:b0:3ab:2d6a:1a1c with SMTP id
 38308e7fff4ca-3ae7f9d9643mr127004051fa.12.1796282118377; Wed, 02 Dec 2026
 23:15:18 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 2 Dec 2026 23:15:18 -0800
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: bin luo <luob87709@gmail.com>
Date: Wed, 2 Dec 2026 23:15:18 -0800
X-Gm-Features: Aa3M54oCFQiuja05f5t4iSWA9aG1aVoL8hGp_W2qmazhp2TQS5i8lw5sX5D9EZc
Message-ID: <CALa7h7GjO7+8TZsf+RjPy=7joRUWZZw-ybnLxKRcWq09LnMpeA@mail.gmail.com>
Subject: [PATCH net] nfc: llcp: fix work and timer teardown order in local_cleanup()
To: david@ixit.cz, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, 
	pabeni@redhat.com, horms@kernel.org
Cc: oe-linux-nfc@lists.linux.dev, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

From: Bin Luo (University of Electronic Science and Technology of
China) <luob87709@gmail.com>

In net/nfc/llcp_core.c, the LLCP worker and timer dependency chains are:

  1. rx_work -> schedules tx_work -> arms link_timer ->
     schedules timeout_work
  2. sdreq_timer <-> sdreq_timeout_work (mutually re-arming when
     pending_sdreqs is non-empty)

However, local_cleanup() currently deletes link_timer before cancelling
tx_work, purges tx_queue before cancelling tx_work (which can put an
skb back via skb_queue_head() when !llcp_sock->remote_ready), and
cancels tx_work before cancelling rx_work.  Likewise, it calls
timer_delete_sync(&local->sdreq_timer) before cancelling
sdreq_timeout_work, which can re-arm sdreq_timer via mod_timer().

As a result, an in-flight rx_work can re-queue tx_work after
cancel_work_sync(&local->tx_work), tx_work can re-arm link_timer after
timer_delete_sync(&local->link_timer) or leave a re-queued skb in
tx_queue, and sdreq_timeout_work can re-arm sdreq_timer after
timer_delete_sync(&local->sdreq_timer), leaving active works, timers,
or leaked skbs on struct nfc_llcp_local when local_release_work() frees
it.

Tear down the work items and timers in producer-to-consumer order using
disable_work_sync() and timer_shutdown_sync(), which permanently
prevent re-queuing and re-arming once local_cleanup() begins, and purge
tx_queue after tx_work is disabled.

Discovered by static analysis and AI-assisted code review; not triggered
standalone without delay injection, and regression-tested in QEMU KVM
(KASAN, LOCKDEP, DEBUG_OBJECTS_TIMERS, DEBUG_OBJECTS_WORK) across 200
nfcsim module load/unload cycles with active LLCP links and against
tools/testing/selftests/nci/nci_dev (8/8 passed).

Fixes: c7aa12252f51 ("NFC: Take a reference on the LLCP local pointer
when creating a socket")
Fixes: 40213fa8513c ("NFC: llcp: Add cleanup support for unreplied SNL
requests")
Cc: stable@vger.kernel.org
Signed-off-by: Bin Luo (University of Electronic Science and
Technology of China) <luob87709@gmail.com>
---
 net/nfc/llcp_core.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/net/nfc/llcp_core.c b/net/nfc/llcp_core.c
index 74bf817..32530a2 100644
--- a/net/nfc/llcp_core.c
+++ b/net/nfc/llcp_core.c
@@ -173,15 +173,15 @@ static struct nfc_llcp_local
*nfc_llcp_local_get(struct nfc_llcp_local *local)
 static void local_cleanup(struct nfc_llcp_local *local)
 {
 	nfc_llcp_socket_release(local, false, ENXIO);
-	timer_delete_sync(&local->link_timer);
+	disable_work_sync(&local->rx_work);
+	disable_work_sync(&local->tx_work);
 	skb_queue_purge(&local->tx_queue);
-	cancel_work_sync(&local->tx_work);
-	cancel_work_sync(&local->rx_work);
-	cancel_work_sync(&local->timeout_work);
+	timer_shutdown_sync(&local->link_timer);
+	disable_work_sync(&local->timeout_work);
 	kfree_skb(local->rx_pending);
 	local->rx_pending = NULL;
-	timer_delete_sync(&local->sdreq_timer);
-	cancel_work_sync(&local->sdreq_timeout_work);
+	timer_shutdown_sync(&local->sdreq_timer);
+	disable_work_sync(&local->sdreq_timeout_work);
 	nfc_llcp_free_sdp_tlv_list(&local->pending_sdreqs);
 }

-- 
2.43.0
