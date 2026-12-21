Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797829960;
	b=lWcM46zDuses4n7AKgMDgcjVixNY6M8mwCliNNMInUCdsRlHjXmd38vk5S7KNJfNWCoQ
	 eYBS806POMtk7tmwq2Et1ZKkoo1XamneHHK2RkCACQJxwcftibC0DbyNXCRSlmidoZIu3
	 yWzwuYrCgF2UUpo7r1Z3DgFvZzZGtrMsdpTsw7bGu8YXK61lNUKQXqGPSx9ue18IwTAm7
	 0MyPDDCAbl2y8fFtco404OH8XEnR0yHkowjdZUZW2BBJE27zuan5o2dh69tj5NKLZTdg5
	 TxKrdVwDFjKUZefaszZuW5SOPcNm+/rrQomyYtk8VGApIcV+S3ho/JlCnfSzpebu2Qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797829960;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=rl+IWLsbyVzxaQz/bpV8v8tNugIOOh0ewL9JRPFX+4w=;
	b=CJMXuEyCPylhkPzkzN7qq2Q1uR8HUZawIQT3b+DZo7z31Ez1EuS7IFM3X+P3Zg7sbXOY
	 y429ItLxZGEIFeYtcmMs2cVY9tMLMzZMSOU93lbPFH1Izo4TdjtDf5iQrXxHJ9sPX7tML
	 ac6kHXUiIPnoFkxMpcRtkvJs60n7sMX/jOfGGjdel81h/f+gIyh/NXOMoNmkh6cbkta27
	 cxt/nywSxI2FTlQb+ehUP2xFof7r/dTzyvvOMLGMtZLhJ2PqKICjmHXXvSbAG2NkaJBNW
	 LeF0Utn6Ukv3qAfThIWyXzdLz+iIWX9sAGLTetjiUXiuZaqzUWSlzPd5XoVQxL7CQtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	spf=pass smtp.mailfrom=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.25
Received: from cstnet.cn (smtp25.cstnet.cn [159.226.251.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43DA2606A31A
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 05:12:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43DA2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-05 (Coremail) with SMTP id zQCowAAHLUYmtShr6Z6BAA--.2313S14;
	Mon, 21 Dec 2026 13:12:37 +0800 (CST)
From: wangyang <wangyang25@otcaix.iscas.ac.cn>
To: Sabrina Dubroca <sd@queasysnail.net>, Jakub Kicinski <kuba@kernel.org>
Cc: John Fastabend <john.fastabend@gmail.com>, netdev@vger.kernel.org
Subject: [PATCH] net/tls: replace smp_mb__after_atomic() with smp_rmb() in
 tls_is_tx_sync_sched()
Date: Mon, 21 Dec 2026 05:12:06 -0000
Message-ID: <179782992659.3852368.9851485838714608241@otcaix.iscas.ac.cn>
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
X-CM-TRANSID:zQCowAAHLUYmtShr6Z6BAA--.2313S14
X-Coremail-Antispam: 1UD129KBjvdXoW7JFy8uFyDWF45GFWDZrykGrg_yoWkZrX_uw
	47ZrsrGa15urZ8ua17JFs3ZFZ3Gas2qF97Wr4fJw4j9a4DuF4UAr18uFyUAw1xKanF9rya
	gF4IvFykA3W2kjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUIcSsGvfJTRUUUbyxYjsxI4VWkKwAYFVCjjxCrM7AC8VAFwI0_Wr0E3s1l1xkIjI8I
	6I8E6xAIw20EY4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l82xGYIkIc2x26280x7
	IE14v26r126s0DM28IrcIa0xkI8VCY1x0267AKxVW5JVCq3wA2ocxC64kIII0Yj41l84x0
	c7CEw4AK67xGY2AK021l84ACjcxK6xIIjxv20xvE14v26F1j6w1UM28EF7xvwVC0I7IYx2
	IY6xkF7I0E14v26r4UJVWxJr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwVC2
	z280aVCY1x0267AKxVW8Jr0_Cr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07
	x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1Y6r17
	McIj6I8E87Iv67AKxVWxJVW8Jr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcVAKI48JMx
	kIecxEwVAFwVW8WwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s02
	6c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_JF
	0_Jw1lIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVW7JVWDJwCI42IY6xIIjxv20xvE
	c7CjxVAFwI0_Gr1j6F4UJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aV
	AFwI0_Cr0_Gr1UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr1j6F4UJbIYCTnIWIevJa73UjIF
	yTuYvjxUqQVkUUUUU
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/

Replace `smp_mb__after_atomic()` with `smp_rmb()` in `tls_offload_tx_resync_pending()` (`include/net/tls.h`).

Affected Location:
- Repository: `https://github.com/torvalds/linux` (`linux-v7.3-rc7`)
- File: `include/net/tls.h:498`

```c
static inline bool tls_offload_tx_resync_pending(struct sock *sk)
{
	struct tls_context *tls_ctx = tls_get_ctx(sk);
	bool ret;

	ret = test_bit(TLS_TX_SYNC_SCHED, &tls_ctx->flags);
	smp_mb__after_atomic();
	return ret;
}

struct sk_buff *tls_encrypt_skb(struct sk_buff *skb);

#ifdef CONFIG_TLS_DEVICE
```

Analysis:
LKMM combinator misbinding in `include/net/tls.h:498` (`tls_offload_tx_resync_pending`).

Verification:
Verified directly against the target source tree; full project build and hardware test were not executed in this environment.

Signed-off-by: wangyang <wangyang25@otcaix.iscas.ac.cn>
---
diff --git a/include/net/tls.h b/include/net/tls.h
--- a/include/net/tls.h
+++ b/include/net/tls.h
@@ -495,7 +495,7 @@
 	bool ret;
 
 	ret = test_bit(TLS_TX_SYNC_SCHED, &tls_ctx->flags);
-	smp_mb__after_atomic();
+	smp_rmb();
 	return ret;
 }

