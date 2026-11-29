Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795927818;
	b=Hv3vcPqYblzubiwJmkA77w7vxo33K7Wvoj6WPmdUtmQu3COw/Uv4pDfo5yN0BTN5QpUW
	 Edvrez/W6ISCOKVGo5j6pd/8sSHPMKS5CKK6BBcqGt+UOmBE0xhBzImeJsh/J1QnT8pui
	 wRc+ugksMdUaX6e7Q7p+KAJWa4LG6tgoSyc+EnNTuWeodXTeLUBmDLxMNWfkgZv/RkCs3
	 CaS+/hJ4ure5aBNKveOS43D1a0XPebylx93Z0z2DGV/j9LmupnUEzYUIhz80OTRYyvYlj
	 IyxcSh6a+lRPKYCS6U9yNCFezDEmBVvXgfr3lXvuOWFKOQAaUgo90Grhpk3h1yEV4zQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795927818;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=I5215P+Gba7qRsJu+wv/lZWPsjA7r4ucEG6tTypfqc8=;
	b=iOEL2lfS5YC/PE682gc/Reg80sVLxyc034K6Ow8lOc/AH/DxhmzkBRJzcjBjQMDO4c9K
	 Q4urcqk7qqjqSBthGp2PCmUNvnp0xKftNJ4wZ5CagwMmZ+FfZ0TCS0au4xFsMz1XuxASv
	 pbmxRQWhvr7GGhdCSZ/nyshbtcOLjpzzdKxlOHtsw2ilHN1rgOaaBH/WWxrSXjnRGgOwO
	 YomWWJPqEP5JyRTTomGKZGLVjidlXDfZj4Khf8BOyFqQJ3zCIRJI1aoDqTYRzrFStHsyn
	 CnmzZ9+5rKojgcZc5I2OS8r9DneRa1azi1F+8YL6Lb9kwd32e7lSkHmYQln+uW0VCnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=andrii.net;
	spf=pass smtp.mailfrom=andrii.net;
	dkim=pass header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=JxBcw0KB;
	arc=none smtp.remote-ip=74.125.82.226
Received: from mail-dy1-f226.google.com (mail-dy1-f226.google.com [74.125.82.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE6CD606A330
	for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 04:50:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE6CD606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=andrii.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=andrii.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=JxBcw0KB
Received: by mail-dy1-f226.google.com with SMTP id 5a478bee46e88-386ab9ab619so13544230eec.1
        for <netdev@vger.kernel.org>; Sat, 28 Nov 2026 20:50:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=andrii.net; s=gmail-2025; t=1795927817; x=1796532617; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I5215P+Gba7qRsJu+wv/lZWPsjA7r4ucEG6tTypfqc8=;
        b=JxBcw0KB+bFS2bjDWMKe9Q73/LyTJtxkQa/DBgyEHwaoEnK4+y337xcu05LmBEtSqF
         /u+rmTejTLD9eY90ksjxOZagzTm6GQ6oCXWeYqtvBhVreW6c13b7OSJ5WNFsZgIrdNNk
         9BP+NqUwWHIvJTvpNalHysfncGT98DXpdIrhxZ9d09gJhDM+HV1MIDgag0EZlfLgl0Xc
         g+BaiC+iyRTHK8NyxorHJwGt3cYb5/GA8Go1JuK/n/MIwKM2OqziNHbWhVfJOS5fOWFe
         Oqc6cfgZYAV7OlSTFjdjJeajVtRQDmvhikt2fl66++iD2OP+MZXTwAVS1pTlZNvE++CN
         uhpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795927817; x=1796532617;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=I5215P+Gba7qRsJu+wv/lZWPsjA7r4ucEG6tTypfqc8=;
        b=BRwTNlhQE54IEi13h13YD0uJxQxDLRyRDt1h51/4QFBVmDyusHdxfHjbQ5aOki375q
         lMzegymE6ZlNlwT+KoS6EbjPFUazw4gdCvYU5JOgPigaowRWXmjCodZPJQa7pSDEN4Mu
         QQm9699nX9EnqoQg8ThjiVaLsMHacn6lfRRIRHMsgf7lN6zd4uYAvDXCZ3B9kj0sboHl
         VTc5mi8hKbpUAe5u1IZKLfVglR4qf7nehoxsGvP08P+w9aMMFfn71tb80bDHLl9/EX9v
         md2vbJ8j1KGg+9gQ7LlXvW5XKAQcZhnDEFQ84XGc0AlXuJe+AX9X+S2VMpMI+BlAeg/k
         lreA==
X-Forwarded-Encrypted: i=1; AL+hErF1s85+b1CkLU917EoCrIiAhu1FhNOd1v6t0R78SLsW1sI2M2fLbshQn3i50HBxLsFepH0KbNA=@vger.kernel.org
X-Gm-Message-State: APuU4Z91A42AlIgab9oWRlrWqhgvD8rFbd/BjVqdoe0Mskl1jNvb8Iet
	sEHm72x/+45oOQJA8I50aZoXz5ex99CP+fI82I+r/No07BCcLEopmgyivM3meujp5XhqUiX8nZp
	INpVOQUESFn0LjX3QypLa1pYyplUR+as5PSqmFRDfIjlzhjcIdv4L
X-Gm-Gg: AZFdTZdkYzrosu1F9IVyXLMogHQ+hiseDyF7c/kmbI3NI6gBkLLW+hBm99iwbgpSkBB
	48OcynCC4nn94eJjB+jnnbHG6gigTNQNzqI1/Tdhx/FGHoUX8K1yAISacoClfJ7rtX6m4bZP/5L
	NrI50elVLuTLvoqhJVSOBQmoGz+mPa8uGjTVaC1thUWdLIVSvGpEJ9THJfjhalU1BYIC7jSd+Yj
	YopgevewqYfMUv4ON0qcGLiB4B9VcpqwAhacHFLt/2H/tGYQg0Q2KCTpTFOl8zlbgbjOFs0Xf6s
	pvBH141DLQYb/LLt6q5ql8/dN7CRQjtsgzqO66F6S2eTLeOkzbq50GuvKF9nMVtqVjBq2P69Lnp
	IEdyDm9Vd/wJNWCMbWbLwZxgU5s4=
X-Received: by 2002:a05:7300:1486:b0:383:6eb6:5730 with SMTP id 5a478bee46e88-38570e24c0fmr34906432eec.32.1795927817091;
        Sat, 28 Nov 2026 20:50:17 -0800 (PST)
Received: from andrii.ai (mac.hestia.andrii.net. [2602:f337:ed:4865:7374:6961:204d:6163])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-38566dd1e87sm4856399eec.11.2026.11.28.20.50.16
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 28 Nov 2026 20:50:17 -0800 (PST)
X-Relaying-Domain: andrii.net
From: Andrii Tereshchenko <opensource@andrii.net>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>
Cc: Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Christian Hopps <chopps@labn.net>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH ipsec 1/3] xfrm: iptfs: don't let the inner MTU wrap around
Date: Sat, 28 Nov 2026 21:50:09 -0700
Message-ID: <10ceac4a-a93a-4ed9-9ea5-356c931664fe@mid.andrii.net>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <8cfaaaca-0668-485f-bc87-f9fde6c4b25d@mid.andrii.net>
References: <8cfaaaca-0668-485f-bc87-f9fde6c4b25d@mid.andrii.net>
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

__iptfs_get_inner_mtu() subtracts the SA's overhead from the outer MTU
without checking that it fits. With an IPv4 MTU of 68 and AES-CBC-256
with HMAC-SHA512-256 (80 bytes of overhead) it wraps to almost 4G,
IP-TFS builds oversized packets, and with ESP offload esp_xmit() panics
on a fragment of one. An unprivileged user can set this up in a user
namespace:

  skbuff: skb_under_panic: ... len:66 put:-14 ... dev:v0
   esp_xmit+0x398/0x7c0
   validate_xmit_xfrm+0x65d/0x710

Return 0 when no data fits and drop such packets; the get_inner_mtu
callback then returns 1, as xfrm_state_mtu() does.

Made with an AI coding assistant, reviewed by the submitter.

Fixes: 4b3faf610cc6 ("xfrm: iptfs: add new iptfs xfrm mode impl")
Cc: stable@vger.kernel.org
Signed-off-by: Andrii Tereshchenko <opensource@andrii.net>
---
Found by an AI code review agent.
Validated in KVM guests on unmodified ipsec master with ESP offload
built in, without kernel changes or fault injection: an SA that uid
65534 set up in namespaces of its own over a 68-byte MTU panics the
kernel on 2 of 2 boots. The reproducer is available to the maintainers
on request.
Tested: with this series the same setup survives 2 of 2 boots with
panic_on_warn=1, and IP-TFS drops the packets (XfrmOutError).
Not tested: an IPv6 outer header, hardware ESP offload, the existing
net selftests.

 net/xfrm/xfrm_iptfs.c | 24 +++++++++++++++++-------
 1 file changed, 17 insertions(+), 7 deletions(-)

diff --git a/net/xfrm/xfrm_iptfs.c b/net/xfrm/xfrm_iptfs.c
index 0313a43aa8a97..c204f41a57f59 100644
--- a/net/xfrm/xfrm_iptfs.c
+++ b/net/xfrm/xfrm_iptfs.c
@@ -2215,10 +2215,11 @@ static void iptfs_output_queued(struct xfrm_state *x, struct sk_buff_head *list)
 		skb->protocol = x->outer_mode.family == AF_INET ? htons(ETH_P_IP) :
 								  htons(ETH_P_IPV6);
 
-		if (skb->len > mtu && xtfs->cfg.dont_frag) {
+		if (!mtu || (skb->len > mtu && xtfs->cfg.dont_frag)) {
 			/* We handle this case before enqueueing so we are only
 			 * here b/c MTU changed after we enqueued before we
-			 * dequeued, just drop these.
+			 * dequeued, just drop these. An mtu of 0 means that the
+			 * outer MTU cannot carry any data at all.
 			 */
 			XFRM_INC_STATS(xs_net(x), LINUX_MIB_XFRMOUTERROR);
 
@@ -2490,17 +2491,25 @@ static int iptfs_prepare_output(struct xfrm_state *x, struct sk_buff *skb)
  * @x: xfrm state.
  * @outer_mtu: the outer mtu
  *
- * Return: Correct MTU taking in to account the encap overhead.
+ * Return: Correct MTU taking in to account the encap overhead, or 0 if the
+ * outer MTU leaves no room for data.
  */
 static u32 __iptfs_get_inner_mtu(struct xfrm_state *x, int outer_mtu)
 {
 	struct crypto_aead *aead;
-	u32 blksize;
+	u32 blksize, overhead, payload;
 
 	aead = x->data;
 	blksize = ALIGN(crypto_aead_blocksize(aead), 4);
-	return ((outer_mtu - x->props.header_len - crypto_aead_authsize(aead)) &
-		~(blksize - 1)) - 2;
+	overhead = x->props.header_len + crypto_aead_authsize(aead);
+	if (outer_mtu <= overhead)
+		return 0;
+
+	payload = (outer_mtu - overhead) & ~(blksize - 1);
+	if (payload <= 2)
+		return 0;
+
+	return payload - 2;
 }
 
 /**
@@ -2517,7 +2526,8 @@ static u32 iptfs_get_inner_mtu(struct xfrm_state *x, int outer_mtu)
 	/* If not dont-frag we have no MTU */
 	if (!xtfs->cfg.dont_frag)
 		return x->outer_mode.family == AF_INET ? IP_MAX_MTU : IP6_MAX_MTU;
-	return __iptfs_get_inner_mtu(x, outer_mtu);
+	/* Like xfrm_state_mtu() for the other modes, never return 0 */
+	return __iptfs_get_inner_mtu(x, outer_mtu) ?: 1;
 }
 
 /**
-- 
2.53.0

