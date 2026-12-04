Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796410622;
	b=DI1/wY8RJGRHfHzrZYnpwmxs9fgUM3ehg32yC+inzG7NE6k7FOxbGcGKtcCtE2koGlEz
	 JpYWprygvCZzCOR+dAv6D6Olk6zOWI+kTlSprpOyWqcDad1XltfXzWqg4lVxP2oEaMYr0
	 e9EsgUDvTfkpnqNhXNNs+SttfOPbQ5SAuXy3s/TUwbtOkF6DNjOAXEL6PQgHi6ICeiRKr
	 NntoBNqAclsVsWSOJDb1hxYG9cBRmLhQAltD7/MqA0HmhRdA+qcvEsHqcvlFn+hYBCpPj
	 g8epUXaPIRU+GhMEcykb1ZOyEFcxJjAx1HcZJNbi9+FWD5+L3eN1RZkc212iOJl4uuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796410622;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iAuBH7yXUDUw07FC/6G9aBwgdRUBubw8+KTzR6VeQ5M=;
	b=3nR5R3p9wiD7eVR5s2BnJ9jwWNizAHRq5ZzzsC2nhOlin+kfjIBSl6oZgdfVebHJETSC
	 BWG/stPUlINB4IoSU9NRCvSZ/Mz03Jeuncdi/Q2/LlUBn+20rCPhIfTO2BiKWuXi4nx6V
	 cFfSgTlx4yDsoKOllwYCXSS3c6O8Q6gmITIZZU53MZJLfU7kn1/luGVqa/6gCpmYAz8N6
	 xVdaYdiZGNrvUVHF0CGv1cwQ6GTenH9fZZqPoav2abbrtxZgybzVQmmGXO4K/RaTduaK7
	 1uU39NBWYqDU3dvvG1n5BnAri6zKtqpAij0dfiJh6r07+/sBHcJXexSHhtI++sxkDbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tTLYMD1K;
	arc=none smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C15A8606A68C
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 18:57:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C15A8606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tTLYMD1K
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b8627e0eb2so1626643a12.2
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 10:57:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796410620; x=1797015420; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iAuBH7yXUDUw07FC/6G9aBwgdRUBubw8+KTzR6VeQ5M=;
        b=tTLYMD1KEow4Ty96kEdjEc4op1kcQAvZ8JNsQLHS8jQz6HECI+NoVi52CeRhMGufT/
         pk9l6MOW3ZX1W7lT94mOR+MhJwGw9lnAW8hO+wX5LAJwp0643zv6mDFy4ZOhTnXe0JYl
         V24cxKosR6ge/mFaX2CzjDdQ340dzbjUfWZP0CrEM9/bLp4dGuDU7udDMXvONtHrj23N
         7f+C/7SDQ5KQBD/s2Uux+SWJ9LUNXTwJ24BqMqVBaH4o9hTW3d7YDnvFg7mW2t0JOkkn
         5y5b8DgklmQXqtoG6cs7mRR03UJe6VlWu3N9mASZCLWpulKu3zkLhbE8zlisAbH7bcbc
         t2IQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796410620; x=1797015420;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iAuBH7yXUDUw07FC/6G9aBwgdRUBubw8+KTzR6VeQ5M=;
        b=qamClDLpauksZo3APvXg6BGEsAhoM9kG/NRhkvnd8kUmxgTifB7SQek1/LeFF3GKvL
         EVvpMM6BpsgP6ouiMoutfhYbg6Sg9m8B4SBRGN+OUZsfxv1dGi+V/Nq7WET4nd4/HnPa
         XY+zZQcEO5hZdocr97vuZbaxrJ2W97J3R+ywk/gEc7lb/mEA/GKsAiC3eEg2BEXZanmG
         QKfxWtf6Vl2wRhnr5J2mjUJOGTl153S1qGusfTFkTZ5pEfCsdRILWM+MHONvB0fRfTxg
         0zAZbT3NYbCVq2RhpH28jDkMyyRuAWbM1bdkLfdYhOlZ2GrffM4oquOgrzTV9nYeFuN7
         tANA==
X-Gm-Message-State: AB4q+uFSTPG1Wp0f60dDRzKDyvjmlFZsltCty2iZYXzLLHKm/aE6HCCe
	ugYIJD4bsk+uXNAWu7WdYVRLuK6JEYrE4FoXZKfLJf1IKZJUlJ6UqVqmgE5kMV114Tg=
X-Gm-Gg: AZFdTZc6gRXPpumtQxiXOSrqXeYA0XaZammBYEs8UnmIee3UXJ9sZYy2Jy4HJ1mBjgX
	vEIFd+guw4kJ3kfyLZAKEMfrBayoGaiIqOi6d8T+PxkGBNr16P8RdK5rAJEaT50n5+D5tc8xYgR
	zr0sN4Ra5FjUT6fSfejN59Rp2Jvn1YvhBvv92sqOMer65smlXIAbW0rlL2x+upB9ET4D2v4QHvb
	Fs0bw+BNIxNSMbi9D+wD6mBuTUNoai1FRusperkED8Ev51+iZhFXod3CdraVoIItMEdW/Y9hiq8
	nWCY5r2ux6O4UN29UIWc9B+DgA5us31qhIQ/PA4lB5h1KYdjmgX6db1/cJPK7EV689eYCfRqfEH
	1wtOTVihTGF8saN9cGsIw6UsOXunxqvEPJEbAVoGz9ir1fblFsBhkBZJszoIPDZC6w3Px/D/Txf
	FSXdkpJmhz12aMQ6shCbDGVsAnl+rxnRBnVlTtSYYU/p64lUaDiucbcvZ/BkSU5rp13daMeEp1r
	sjSSJEZj9NrAilth/wmpcQN7+2xxqC6bthL+yyPl5vXtEgvbigNE81knxReEsCc58b5ZHIQuZLc
	HYrhni2amKxcmmI1Elnk7zTfG9tmX7kr6ALP0PsCXqoYc/abKj7vF4sRVUv0r0fHgL+B8Sw=
X-Received: by 2002:a05:6402:1955:b0:6bb:b38b:5295 with SMTP id 4fb4d7f45d1cf-6bcc1d0a663mr1851818a12.11.1796410620245;
        Fri, 04 Dec 2026 10:57:00 -0800 (PST)
Received: from buildhost.darklands.se ([2001:9b1:ff:d701:51eb:176f:63d9:53f8])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbc00d2b2sm1197070a12.35.2026.12.04.10.56.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 10:57:00 -0800 (PST)
From: Magnus Lindholm <linmag7@gmail.com>
To: netdev@vger.kernel.org
Cc: pavan.chebbi@broadcom.com,
	michael.chan@broadcom.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	Magnus Lindholm <linmag7@gmail.com>
Subject: [PATCH net 4/6] tg3: honor NAPI completion before rearming interrupts
Date: Fri,  4 Dec 2026 19:54:48 +0100
Message-ID: <20261204185640.2332668-5-linmag7@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261204185640.2332668-1-linmag7@gmail.com>
References: <20261204185640.2332668-1-linmag7@gmail.com>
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

Both tg3 poll callbacks rearm the interrupt mailbox when
napi_complete_done() returns false. This can defeat interrupt deferral
during busy polling or software IRQ coalescing. Honor the completion
result before rearming or kicking the MSI-X refill path, as described in
Documentation/networking/napi.rst under "Scheduling and IRQ masking".

The Broadcom NetXtreme/NetLink BCM5718 Family Programmer's Guide
(5718-PG107-R), pp. 232 and 234, describes returning the status tag to
the mailbox after RX and TX processing finishes.

A driver audit with Codex identified the unconditional rearm. In a QEMU
guest the reproducer ran both tg3 poll callbacks on empty rings with the
NAPI busy-poll state set. Each callback wrote the interrupt mailbox once
before the fix and left it untouched afterwards. I tested traffic on an
M3000 BCM5718 with three MSI-X vectors. I did not measure a change in
hardware IRQ rate.

With all six patches on a BCM5718, ring_reconfig.py passed channels and
skipped reconfig_tx_stall (no combined channels). Changing ring sizes
resets the PHY on this 5717-class ASIC. The ringparam traffic check
timed out at 1 RX / 31 TX with a nominal five-second startup window.
Peer reachability took 8.7 seconds at that depth in a separate run. TCP
then passed in both directions.

Fixes: 364b6055738b ("net: busy-poll: return busypolling status to drivers")
Signed-off-by: Magnus Lindholm <linmag7@gmail.com>
---
 drivers/net/ethernet/broadcom/tg3.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/broadcom/tg3.c b/drivers/net/ethernet/broadcom/tg3.c
index d267d1e94322..88f2062f062a 100644
--- a/drivers/net/ethernet/broadcom/tg3.c
+++ b/drivers/net/ethernet/broadcom/tg3.c
@@ -7317,7 +7317,8 @@ static int tg3_poll_msix(struct napi_struct *napi, int budget)
 			if (tnapi == &tp->napi[1] && tp->rx_refill)
 				continue;
 
-			napi_complete_done(napi, work_done);
+			if (!napi_complete_done(napi, work_done))
+				break;
 			/* Reenable interrupts. */
 			tw32_mailbox(tnapi->int_mbox, tnapi->last_tag << 24);
 
@@ -7410,8 +7411,8 @@ static int tg3_poll(struct napi_struct *napi, int budget)
 			sblk->status &= ~SD_STATUS_UPDATED;
 
 		if (likely(!tg3_has_work(tnapi))) {
-			napi_complete_done(napi, work_done);
-			tg3_int_reenable(tnapi);
+			if (napi_complete_done(napi, work_done))
+				tg3_int_reenable(tnapi);
 			break;
 		}
 	}
-- 
2.43.0

