Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795917654;
	b=oA+972PD3tqVISoz/tJBVcZ8Pwbse6Mj3+MY5Dp7p2DF0UrR6OPVyQCYYKRZd93Vn06c
	 SZk0RPa6Um4nzoBQVcguiPtEoo01Bu9ZS97A2IKfB3N8Q5I4Xw1g9vHAPCQ/wcDLn2koX
	 XC55GB84e5NGkOe16TcCPMUf9g2Azm+n0047+pgAkgBFVgp58rYF1loxdFkiIBlJhphi3
	 t35j2VtswkudP9nuH0q8mf/BQz3GaTUCw53u+PUevDFMHL2zKpuhKqoAE5tOrFotjsRHE
	 w0/EQl0zb5tPso8cyq2ed/nnW1noQqychbLWIIuHZACuMTl/hZnESdbmkrSFDW07XsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795917654;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Kr4+CIp0OyMS3P43z0dXIPJU2QAiHr5wTzugTPF8gCI=;
	b=U/9y3CUGY5bR6p3Ust1sJW69Frkwfn4LPVz0ZmVSwNiESlUI2ImWyqM8n5zNY3CYyk56
	 99lHGaz8a4PYiCmeeS4lVEKHnvIoR2X1Jb1iyw/IErzYXNqG86j6u2qtFrC3ROLnZpfOS
	 azWw4aQ6lnpDgbWcpltEaCTvzPqXDdfEWnB7oGq4rzzBAQaMRTIdys9eeyOYAW2EL0V0i
	 F2ecmKjTUTmQ+WXktlXE2odiW4swem6p1TuOYfETg/oiU62+OW+7waTSdLzxQSCfX2tFE
	 wsKTFWuy2NH8eQU5eh4xABYQKCNJkINgBtHW651lOWMRXlEkJHp/mQwKJJuslZDRKow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=andrii.net;
	spf=pass smtp.mailfrom=andrii.net;
	dkim=pass header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=GXoqln+N;
	arc=none smtp.remote-ip=209.85.219.100
Received: from mail-qv1-f100.google.com (mail-qv1-f100.google.com [209.85.219.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADD1E606A33D
	for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 02:00:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADD1E606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=andrii.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=andrii.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=GXoqln+N
Received: by mail-qv1-f100.google.com with SMTP id 6a1803df08f44-91e8a05ec5aso123132096d6.1
        for <netdev@vger.kernel.org>; Sat, 28 Nov 2026 18:00:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=andrii.net; s=gmail-2025; t=1795917653; x=1796522453; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Kr4+CIp0OyMS3P43z0dXIPJU2QAiHr5wTzugTPF8gCI=;
        b=GXoqln+NmGvnoMiJbSTZ4bK8VeLYfIuZTcFPeIpb27FWRclLb4Q9v/mQ8iyhilmpo9
         Y4nuTiHbULAQp5HQGZ2pU51OCHRTkB8MIMMQm9RgEPy/YAXqihLtnMocRKoDjABDp2gP
         1JsHagsywpLkUYB1Q0RyeLo2+kZJbs043YRLD8+Olh11mP1c5bxSAmvq0OaRJEReVHfj
         xQg5CV7K6uRgqDW1SRbNbaVSdhCq4FstiNF7DKrC7ebTxAwLUTb6XK6PvsScUPDcqjxW
         Zzg2AyE2o0eNwr/RJtUNvWyhdprmLXh81HxKIOxBmN0C40UvnmNjwUy5nTlMMKGxYeBz
         3GGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795917653; x=1796522453;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Kr4+CIp0OyMS3P43z0dXIPJU2QAiHr5wTzugTPF8gCI=;
        b=xJwI3ijiaMF24rbVoxA4e9z+N43lW8/EA4NzTP6vPP5NCJU83zRedtI2Uv2DT4O+I1
         /Y6opuwOs7yU+eByba/OzekoLxyqFg/OyMzWH/Q/KX0PG6xkLpv+bjp1rxufmnjJp/tB
         vQZ4/fmQ4VwVv8VgPwv/CzAqbsyBZ2kiwITgCNIAyYtcugEqKkxxvVooeNMvVIRFPveJ
         Uimppeq+UUqwfo6G8qcATWHboEuALkvTGwIF+dR9B4Qr/VSx8ApI6N7YJZZqWMSpnRMc
         gOopBsBD7LbcjF/tk8SMG9P6b7vOSnlyS7DnZcLdHcUf1/Q2sDKB8M8Q92Ze0OtU0cHG
         u4EA==
X-Forwarded-Encrypted: i=1; AL+hErG+UCixFBWc4w1ykuuRiMixZfGNdlRMCw0oYVwxPuA4PJgFDHU1NYdy8qiaskfBJSuEvH2wm0o=@vger.kernel.org
X-Gm-Message-State: APuU4Z9NkjrIgFxztb1dsTXatAkm8iX4glqxJEC6EWz7ba/9D94VuBN3
	iBBVxEhSXS6Facd81hrp+eFu2jbAjd3UlPKLS5BiLvDTVJM5YzyYkxMvV4n9vX8FzMtkV2Ds2s8
	tZ58Z5hLM/NWZX4TVItqDZrLwbV9SBs/Z7blaP7f0Tsol3doEYNHK
X-Gm-Gg: AZFdTZcsDfs5faC5Gud8Plh8bYy1wf3cESSc8Ixl0ENdSlGK/gM7WD3SAJb96x37QhM
	KABUXPZwXQvCqkgDoAc9wQsSH9UnduwXsflbLjQaVOVzliEhmPrBK6bSxipg+JVBquhKk2Z1oy+
	jh7A+jSBOrGScjFiTEbRlmEaURtMkzSfcSrHMIef0vHJNtcsRJY0I3vUMN3qsGbhKGh0xbmFLV0
	+0YZvYxuMqX+WgDJS+5t5Fcb+jH4XyvkWuJmV/8L1PZVq80bHaEfiR2pIDFUjpsD6um1Nppvt2p
	jhd+WjxpbFkXLqLIIJyI7URFS/KDcDt0b0FTKnh7c/hJIPs8rVyYj6El9b11LJdNgRTGHnyLvQV
	bGDxxtd1OWg32UFroLQ9QCDojpbU=
X-Received: by 2002:a05:620a:2728:b0:93e:fc4e:c490 with SMTP id af79cd13be357-949ba9c721emr5335840485a.15.1795917652572;
        Sat, 28 Nov 2026 18:00:52 -0800 (PST)
Received: from andrii.ai (mac.hestia.andrii.net. [2602:f337:ed:4865:7374:6961:204d:6163])
        by smtp-relay.gmail.com with ESMTPS id af79cd13be357-949bb3de1c9sm246959985a.17.2026.11.28.18.00.50
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 28 Nov 2026 18:00:52 -0800 (PST)
X-Relaying-Domain: andrii.net
From: Andrii Tereshchenko <opensource@andrii.net>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>
Cc: Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
	Simon Horman <horms@kernel.org>,
	Christian Hopps <chopps@labn.net>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Andrii Tereshchenko <opensource@andrii.net>,
	stable@vger.kernel.org
Subject: [PATCH ipsec 1/2] xfrm: iptfs: charge shared fragments to the inner packet's truesize
Date: Sat, 28 Nov 2026 19:00:43 -0700
Message-ID: <18d5643f-80ac-426d-9c41-9c23de7ef087@mid.andrii.net>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <11df3eb5-b410-41bb-9198-b6c64654d029@mid.andrii.net>
References: <11df3eb5-b410-41bb-9198-b6c64654d029@mid.andrii.net>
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

iptfs_skb_add_frags() gives an inner packet references to page fragments
of the outer packet and adds their length to its len and data_len, but
not to its truesize. Socket receive queues and IP fragment queues then
take these packets at a fraction of the memory they pin, and reassembling
inner IP fragments trips the truesize check in skb_try_coalesce(). Any
host whose large packets cross the tunnel can trigger it, on a receiver
whose NIC driver builds skbs with page fragments:

  WARNING: net/core/skbuff.c:6355 at skb_try_coalesce+0x4bd/0x4d0
   inet_frag_reasm_finish+0x12e/0x2e0
   ipv6_frag_rcv+0x9b1/0xda0

With panic_on_warn that brings the receiver down. Charge each shared
fragment the bytes it references, as skb_segment() does for the
fragments it shares; their real truesize is not known here.

Made with an AI coding assistant, reviewed by the submitter.

Fixes: 5f2b6a909574 ("xfrm: iptfs: add skb-fragment sharing code")
Cc: stable@vger.kernel.org
Signed-off-by: Andrii Tereshchenko <opensource@andrii.net>
---
Tested in KVM guests with 2/2 on ipsec master: without this patch it
trips the warning and finds a socket charged 1.9 MB for 2.9 MB of
queued datagrams; with it and panic_on_warn=1 it passes, two boots
each way, with lockdep, KASAN and UBSAN clean and xfrm_policy.sh /
xfrm_state.sh passing. Under KCSAN-strict it reports nothing beyond
the unpatched baseline (tick_nohz boot noise; nothing in xfrm). The
proposed IP-TFS KUnit tests cover this too (iptfs_add_frags_test and
two more).

Found by an AI code review agent. Validated with the 2/2 selftest on
ipsec master, no kernel change or fault injection. Tested against
that selftest.

 net/xfrm/xfrm_iptfs.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/net/xfrm/xfrm_iptfs.c b/net/xfrm/xfrm_iptfs.c
index 0313a43aa8a97..0b9642208c71f 100644
--- a/net/xfrm/xfrm_iptfs.c
+++ b/net/xfrm/xfrm_iptfs.c
@@ -460,6 +460,12 @@ static bool iptfs_skb_can_add_frags(const struct sk_buff *skb,
  * that the destination @skb is compatible with the walk and has space in the
  * array for the to be added frag references.
  *
+ * The truesize of the source fragments is not known here, so @skb is charged
+ * for the bytes it references, as skb_segment() does for the fragments it
+ * shares. The source keeps its truesize: from here on it never enters
+ * socket, fragment or qdisc memory accounting, so the bytes are charged
+ * once.
+ *
  * Return: The number of bytes not added to @skb b/c we reached the end of the
  * walk before adding all of @len.
  */
@@ -495,12 +499,14 @@ static int iptfs_skb_add_frags(struct sk_buff *skb,
 			tofrag->len = len;
 			skb->len += len;
 			skb->data_len += len;
+			skb->truesize += len;
 			return 0;
 		}
 		/* advance to next source fragment */
 		len -= fraglen;			/* careful, use dst bv_len */
 		skb->len += fraglen;		/* careful, "   "    "     */
 		skb->data_len += fraglen;	/* careful, "   "    "     */
+		skb->truesize += fraglen;	/* careful, "   "    "     */
 		walk->past += frag->len;	/* careful, use src bv_len */
 		walk->fragi++;
 	}
-- 
2.53.0

