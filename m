Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797560239;
	b=OjFnCfl79d91QZ7Hvf/rxcFgYle11f6ai6jbJ2/nNtVuzxoOAMED5xvj8EObY7A7+yuG
	 dChaB1htOSKOwGB5ci2445r+H5+agS4QpbgKyD9EoHpZMehYRrxuDKUEA0m7/5AHYrlDc
	 KXxnk7rknpMbI8DnAESoPBOatC/OK11T2qnrAc/rBorpInQ9k8tNb1j21E36gIb96oQRv
	 5UL2DhT7o4fYx/GpX7POFy+YQHvX/3EZMkq7CJnl66HEmBkKVFmwXMj9oSPKKi6OiEmp8
	 aGhQ1maRh+s5UTK9rXrc+TUGk3dLEyBZfAA78fA97KLCjdomjST8wtbYFPtCwI4Q8cA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797560239;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=iwIqMUfticCARsT1mZmtSA/3WrehpS5Vi2KmE7lR7/g=;
	b=Qz5PTCjfc1pWtIL+C4N8BuXBKAYxc3Giwjl9oNGRW5sxX4WLoaSO6sxW6FcdIyrIL5zy
	 VIsY6AehL1QKuLpiftkI2UpkT1CFvo9JatI3dlfs0E2IK5R+2oRiD22w2CUA9HiFO8qVv
	 h2IVo5hC1E5ZU07SdFtuG+p3RSugYbGfn9w0rONI2Ijp5s8Erq97CJnfhiAEjRSJFvzjK
	 JCzUmBhyH7EczvzpsiAItcl8o9YXSkUkhoKFlm6xHS3UgyvNr4KN/H7vnSkVwvqjnkI67
	 2zkoKOfuaA21mWSq07Kz4iup/lWLwxlKjrj73nzPv4WResyDfSTw2ccOXsAJRG6D/Jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dU91eZdu;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D97E9606A333
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 02:17:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D97E9606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dU91eZdu
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38a2dca7d39so2223477eec.0
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 18:17:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797560238; x=1798165038; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iwIqMUfticCARsT1mZmtSA/3WrehpS5Vi2KmE7lR7/g=;
        b=dU91eZduNUG8yUg9+p5Hz08bETBHDasnaci97fHqyiqlRSIC/EOILI1b0fLzUef8Ww
         DTCqFUGpA1sVSIJCUO+dwxiEDiTruWRhwq31q5Jy1crt9hxVxeKf4vCa3FVw+U8wfBly
         uU4PUxe6i1uGD0deqm17wwY5ySR4dpHsim1gedoqZasvo+iKajqZQiFS7mQh7xqHzu5B
         WsqsKLvNgQAVsjZSZdOZpB98dHJrCRVzyafCuWYBZsoBg6FSv1IBpduZS3Uxv3bmG/oH
         2bXxtExa4nn9KKk/0DKnuiDKE9UJDv+N1HDFe9+Gs2Bc/GJP4k2l4et/snGTaB36ds/E
         5kdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797560238; x=1798165038;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iwIqMUfticCARsT1mZmtSA/3WrehpS5Vi2KmE7lR7/g=;
        b=IYyfYUF3Dy29ETyFzVoN1YBoWu2eNsT7Epkoln2ICO6AFdfJarpUXuEssH/PuOt0Ka
         oPlev9RrD12gb3fnw0PmUhScdU9eiwxvbEpYufaQIpBtkILjgsX67A12C0DuPLA5FS4y
         5MPy0Ct9N4PJeGB1HxujYfUFlvULtKGx6V0X+pLDShZlM82XE6Q9/f7IGs3Pv/T0cReD
         knPieqpjWhO/K/0AQyDMzVMbtDk6YqLluKiO2pg6No7DOhwTKaBbUm7sHPqhcnTISQkY
         3isQ33yf8oN1t6OHSAnYOU4PiCqSrQmKB2CKuDKYqV2OCSo2ybrH9vRLXgVeozNJ8rty
         xqxg==
X-Gm-Message-State: AB4q+uHmCW+NQhIfjn9P8TUaOZOSoQMNiNMGh6vLqroESsIgiWvnFyzi
	SMlsFyyCFUnjCctP3Fe3ajdWzyQlRO5FtXzgbrpBGBsdGEteOrsQ59n7
X-Gm-Gg: AZFdTZcDO82Nehxq7jsx/LKn/QLgy6DYbUad6vXKZhurNIbCvhSpT9bVH+EPng1OKOj
	GFO/jvm6NbiTHc0TpSC4lbMc2ULFDZW5H5Xw0ye6o+FRHYX126J0WJ/mDXk290n78z/jABsPD5z
	6od2TFqeMnmAECg4iLwCzFeGRDE1uj83tEm1ZFjS+kh5HvqVwVsle72hgBSrkKdWujYe+2Kc5v4
	bAOy2DFZ1VeXa5on+HxTYYA+DP0f+9Dh8GZj3Clnt6LBE7YfcQeYcCtqt3oyfMMIUpqK8YwijSR
	WN8tJz2Zgbwp2CBGZbNIgqYPwAWEq4rR7lM4pVoQ5UtR3zjJYCXSJBrkPcBfaiwfqS2ZwwBPDGL
	f1t2X8gDQXI5DUVbCXefv0FhiTuz7xwXG07BHpyOXiU+U81DffDvUQpYVALqjn/daBJmRfkw6oh
	12U2O0SJ4sdNVSX1EPgLwMQC9oHw45RynfxNGYE9OIBE2hi1n2pp9mDYnnK8R/bbxmO/Gcg+iaw
	VeBD6n/cD99DbDAB+h+zFbdp8cSw65DtXHZgmUO+tZj7aj5ePdlqdn/QbIX3QvDG+i9jO/3J3oK
	i2T0V895eC4Wvt6CzKRNmIrivgdgS1TsPDvwvYfBQ8/mBwBz2qBnf460uu0swBgiFZqIhqXtRgI
	wwub90wOhvabHYL2+5gQXjkZNy1T5t4OmV3lQj1NhHD8TWIwtLf9fETqqwW8G4uVc83KGhy0Hly
	PFMsg5jLsTRg6hzTxLwQ==
X-Received: by 2002:a05:701a:815f:20b0:1b5:4b48:b9ee with SMTP id a92af1059eb24-1bc09e4270dmr3483904c88.26.1797560237826;
        Thu, 17 Dec 2026 18:17:17 -0800 (PST)
Received: from localhost.localdomain ([38.114.108.154])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b86sm21298690c88.3.2026.12.17.18.17.14
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 18:17:17 -0800 (PST)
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
Subject: [PATCH net-next v3 7/8] xsk: put cq_prod_lock of xsk_buff_pool on its own cacheline
Date: Fri, 18 Dec 2026 10:16:44 +0800
Message-ID: <20261218021645.7963-8-kerneljasonxing@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261218021645.7963-1-kerneljasonxing@gmail.com>
References: <20261218021645.7963-1-kerneljasonxing@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
cached_tx_need_wakeup which sendmsg() reads on every call.

Give it a ____cacheline_aligned_in_smp line of its own.  It is not
made a group: there is nothing to group it with and no size to assert.

Signed-off-by: Jason Xing <kerneljasonxing@gmail.com>
Acked-by: Magnus Karlsson <magnus.karlsson@intel.com>
Reviewed-by: Björn Töpel <bjorn@kernel.org>
---
 include/net/xsk_buff_pool.h | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/include/net/xsk_buff_pool.h b/include/net/xsk_buff_pool.h
index e393ec631bb8..b176bafb0be0 100644
--- a/include/net/xsk_buff_pool.h
+++ b/include/net/xsk_buff_pool.h
@@ -100,6 +100,12 @@ struct xsk_buff_pool {
 	u8 cached_tx_need_wakeup;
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
@@ -107,11 +113,6 @@ struct xsk_buff_pool {
 	struct list_head xskb_list;
 	u32 free_list_cnt;
 	u32 free_heads_cnt;
-	/* Mutual exclusion of the completion ring in the SKB mode.
-	 * Protect: NAPI TX thread and sendmsg error paths in the SKB
-	 * destructor callback.
-	 */
-	spinlock_t cq_prod_lock;
 	/* Own cache lines, as zero-copy multi-buffer Rx writes it per packet */
 	struct skb_shared_info sinfo ____cacheline_aligned_in_smp;
 	struct xdp_buff_xsk *free_heads[];
-- 
2.43.7

