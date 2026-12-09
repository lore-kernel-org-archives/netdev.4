Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796807411;
	b=uSoD/4GNE9fP+Ft59JYZiSjV4pAN9Yc0GWrmm1HAIDt2bEakopLP3SyIuJ1bM7u1i4y1
	 zfOB2cGaquDNmQUoY44yyn9Oy+3HBCibvgNxQpnaPDggrsRN654FrpDFb9wV+ldXuwvpd
	 R+aLMZJqwhxN1HuJBPn60XTqKjGpM+sjuduancbq4iLBte+UWKO9vdg/LgdvZZGhFQ/MH
	 1Ky/eTf+Z+tVbMZmRa6dUvwRtFEbL7uCz5DGwcDVPuem+rZs8WcEMBfL9FnBILyE22NEz
	 uSA5r9Ci+fkl84cpYlYc8eYnzBnLSK78owAfODHt87xCgpCtbxZ5VyPZVCqYmlJyUaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796807411;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JeT39qFxSpTcfW3CUoxscmlWIOQj9UTNe79Semjddcc=;
	b=is8HPldDuEWTPeNkmY3seNj7lYCiS3Bf3kKKH4BzW9IEnJISE/Bw1v3FATinVGe9axCw
	 bzQhicaT3kp6EBLfVZRUGC4ms8gWI8PfcWzLS522xsNHIbgbAWd3hsmZ44EQLz59McmXQ
	 MF14oasy/MG88t5WoeMPAsjnhr3dC/TAAxcc3in0Knu3CKStwJPdO9RtvjZ9H7yeNYEx+
	 yailqjR57qRHT0j8YkyoHE7e1IXt/1QyaPFkOBCNyKiuP31ZvYUbv3Tr/qe3Dzjiqui3G
	 1nE4vbMOEOwPkFYLiODX7JS+oeHsAIJdsakP8mSEENeNC+lDfNa9Jz9uqk465kE8B5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0aUfwwX6;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE209606A31D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 09:10:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE209606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0aUfwwX6
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b589050416so918121c88.0
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 01:10:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796807410; x=1797412210; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JeT39qFxSpTcfW3CUoxscmlWIOQj9UTNe79Semjddcc=;
        b=0aUfwwX655yEClcdLZFf+M+EcIapQc4gAk4yVMBLNyC5y3NW8ce0Mh30/uhshD6tO1
         NVO03Jf5I6Hd2immhIJXa/ImORMiRkR3/oFI/QPGE6A5koQjUjF0uyxBARTDeHv1cp2Q
         24jq+8JzK7daxLx+dm5UWvX7y/5KFD0xbcRpJSjr3xLkARpB1VssN7Y4J6tLGa0hobkf
         L2qdGnymLwrp3/jrTs+pF+xLJZYjRnzVXFLC7b5o6pW+KqXiGwKihbDuohewuV+w7+8y
         tIJLmAi0pdnfSE1yl+/UbMogaRUex9XKgwnU7OdtGy7dc09WZ6gJUaqzMFPVc5KNydz4
         kn/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796807410; x=1797412210;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JeT39qFxSpTcfW3CUoxscmlWIOQj9UTNe79Semjddcc=;
        b=rD29tPE1flFZthf/nb/b/4lJKJpAasnZxTUu4ZxMdgqkvZtBMpkMu5TnTrvmL/V2b4
         6/CwXE5VxecvE9nXrkRGb22SBq2qYany8kcMTYCA0zDz+4nSzasCZzdaL38miwFulD1b
         oJfrh31RoQzJF5pgmXEfpZok0C1D2XJL/3cf4rG10llmUKB8ocjKcHx/v+o+1Yilxb5A
         5TDK42TXMTS2xIQjNL1HTJgjakzHWlfqoQkq2Sv27uNme/pWSnyCVsoB+lhSDY4qvQX2
         RVuLfxaqIU8ROKjn8eJcCvLrJZ2piNPNnFQcZruvNMhtcNmfEti6bxGD2e7hxJ+Psiy+
         0O/Q==
X-Gm-Message-State: APuU4Z9XaWt2Q3jur0RpPnAjJ22+r4/x9e2IXzA//AVFWTxb5MAUL89g
	D67KtV58wfYH+eyl2sgPN05bKRt8xE5xoyp2w0C3WSKeQ5r879WH7H2F
X-Gm-Gg: AZFdTZchbZxrb+W0gpyFPW+y9KUvcPp8MdpbC674ZAJXlivZvfJ1IzmG0JKCfxZc9nN
	dJRfvz2JUVXbY1h9UgcberJ+jt2BD3Q82ErvmJgIjrH61pfNqa60JoTegyzlrykqInsfHXmeFnK
	yC0BIJjyMIbXGaZiOhRBHYwXeKxZyn/oy7AvZ/CKt1u9fpQJfOv0qEVCg/y67i/RFRYKjqQLny0
	mZwowf37O1q7iHbeiPsY0raqh5H/Yna5+qOFp2s9libqR2sgfCWxPW+KziTYMYC7Wnr3Yr0Tjky
	jxVik2M+0wioejnjO1aSAf/y4oLGsNoc3vsoYWUBDblD0WPOwoR7Bj5K4WUar5i/cUcIGVe8jWC
	dBlvTZeXiE4R0qGt4eVl4fhpHsKpdJIZ13zl5rBOvTnvrCo1lkggLvmwDMitzu2sKJDgPav+eCY
	hOEOA9gySOS9oAg8J73Ziz+DDdgamSr1EdsW4iO6LxWNgSRdTq9bpWs71rA98SGWfdqeQNNE9Nu
	53tdti/nPM7vHLer+8lUdOHTTJToXV7whtPKYN/BkJcUL869p/Upi1w4jAiZetdTYdZuJ95K86Y
	5UQlytH7Vkmy2UyoaTOKCwmHrM3JYe+Md5Va8qZOhETQlIbGrTwx24jydvgtJVWbKYxJ4J/MgwA
	Frkb83F6bEgiCwbhfq1ZjhRPrxhl7OviC2mWhDlbN1n8ItkqQBBhwKPDdgOQsKUo8YzdDKDaL/s
	T7oeRIdGTtZ6PccpNI9oY=
X-Received: by 2002:a05:701b:250e:b0:1b5:c931:c2e with SMTP id a92af1059eb24-1b5fe82cf48mr1671752c88.17.1796807409997;
        Wed, 09 Dec 2026 01:10:09 -0800 (PST)
Received: from localhost.localdomain ([38.114.108.154])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befe690csm5812060eec.28.2026.12.09.01.10.06
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 01:10:09 -0800 (PST)
From: Jason Xing <kerneljasonxing@gmail.com>
To: willemb@google.com,
	magnus.karlsson@intel.com,
	maciej.fijalkowski@intel.com,
	sdf@fomichev.me,
	bjorn@kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org
Cc: netdev@vger.kernel.org,
	bpf@vger.kernel.org,
	Jason Xing <kerneljasonxing@gmail.com>
Subject: [PATCH net-next 7/8] xsk: put cq_prod_lock of xsk_buff_pool on its own cacheline
Date: Wed,  9 Dec 2026 17:09:32 +0800
Message-ID: <20261209090933.58563-8-kerneljasonxing@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261209090933.58563-1-kerneljasonxing@gmail.com>
References: <20261209090933.58563-1-kerneljasonxing@gmail.com>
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

In copy mode the skb destructor takes cq_prod_lock for every completed
packet.  Which CPU runs it is up to the driver: drivers that
skb_orphan() in ndo_start_xmit(), such as tun, loopback and virtio_net
without napi_tx, run it right in the sendmsg() thread; virtio_net with
napi_tx runs it from the sq NAPI or from virtnet_poll_cleantx() in the
rq NAPI; veth runs it when the peer consumes the skb, in a softirq
scheduled on the sending CPU. In none of these cases is it tied to
the Rx softirq of the bound queue.

The Rx softirq takes rx_lock and updates the free list for every
received packet, so the two must not share a line.  Nor can
cq_prod_lock join the zero-copy NAPI writers, next to
cached_need_wakeup which sendmsg() reads on every call.

Give it a ____cacheline_aligned_in_smp line of its own.  It is not
made a group: there is nothing to group it with and no size to assert.

Signed-off-by: Jason Xing <kerneljasonxing@gmail.com>
---
 include/net/xsk_buff_pool.h | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/include/net/xsk_buff_pool.h b/include/net/xsk_buff_pool.h
index a05ee71edb5d..5e0dd5992209 100644
--- a/include/net/xsk_buff_pool.h
+++ b/include/net/xsk_buff_pool.h
@@ -99,6 +99,12 @@ struct xsk_buff_pool {
 	u8 cached_need_wakeup;
 	__cacheline_group_end_aligned(xsk_pool_write_txrx);
 
+	/* Mutual exclusion of the completion ring in the SKB mode.
+	 * Protect: NAPI TX thread and sendmsg error paths in the SKB
+	 * destructor callback.
+	 */
+	spinlock_t cq_prod_lock ____cacheline_aligned_in_smp;
+
 	/* Members written on the data path. */
 	/* Protects generic receive in shared and non-shared umem mode. */
 	spinlock_t rx_lock ____cacheline_aligned_in_smp;
@@ -106,11 +112,6 @@ struct xsk_buff_pool {
 	struct list_head xskb_list;
 	u32 free_list_cnt;
 	u32 free_heads_cnt;
-	/* Mutual exclusion of the completion ring in the SKB mode.
-	 * Protect: NAPI TX thread and sendmsg error paths in the SKB
-	 * destructor callback.
-	 */
-	spinlock_t cq_prod_lock;
 	struct xdp_buff_xsk *free_heads[];
 };
 
-- 
2.43.7

