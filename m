Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796620508;
	b=2ozYV58XOQYEhBlfVIT2UTwmbmDsSycs+jf8icWRxjLkKI6o1zh9xleDIEysRWbwATVB
	 +w9ORX1HlEAG6XyrcpL4JM/XI8DI+aivS3IqJrc2/xomQ+p+LtPOPSCGHAGklRnWBKvvh
	 hkcECovIJmH1YghBGo2G0sJZ84hN2bnuzt62cgwdkzB2wUeimWR4e9O1mAs+gcrM5AkUu
	 KXxz/csJxGSNxPPXcH/ZrIB90CZA3ByAJylHdUhN0jr1JTV7TeRoApU4pbETGjQd2DWDj
	 30Hs7OGBO/dWp4zFn8vu4er0Uyj1kE/9Z2T9qkj1shQE2ITxRcqj0DyFg06zdrjQYmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796620508;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jT3+Rn3wrbU3B5RFkVOgp7PG5v9BNBfEIZkNK+I7lzk=;
	b=lbeBPPUArc4pvqqxZCMhG/xZSM7fg5aOdS6OFP/CFhga/9ZmBoflYG9J9Eb7Rgao33So
	 mf0uRa/w6dMs8vg0kWQGNWARsk8knGZz3/hTLtmAibtdTg6mIHiAoPDH9KTLKy9pYWGS8
	 x36SK3/wMB7U73KKmtN8sjNWpSbXgN++D12HIqa2aNWxP1vqWKZ5hpBlhzjWdnvqtLOvm
	 i+2beXhVrm1pM2o+nsoHm3Rv+Vap9jw4zSqQM7ADc4b0U9ZExQyKTtjap8p4Z11H8FN/P
	 mFE4s5nUiUIIizUkJo0EEoV15Hk7+Z8+LJDGpwOu025sIxDef5TZmMojQv6zDdtCLPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="PE0Vr/Op";
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5049606A324
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 05:15:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5049606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PE0Vr/Op
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-33fb4680717so2747296eec.1
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 21:15:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796620507; x=1797225307; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jT3+Rn3wrbU3B5RFkVOgp7PG5v9BNBfEIZkNK+I7lzk=;
        b=PE0Vr/OphG2imByhaVScCfbuVN2xKW9iXkXqlmIsfsPAiWyq9DjVFAaXaDLnl+90Ae
         OvAT357FSGSILTTXiceFNSp4SzXbFoF+Ut/e/374Cn5KdlmvjLTd+CrJzOwz0KP2rfS5
         10LZhp2zYs7v8dd00TmeAVjnbJCDE9Tr0y1Ypf/EDd7WGAU3WBbRi9pFoXaVAhWnQmNB
         HfuPkghSW4kiNngkGp8yP2a3iIdfOGWQXSdmAgm9ENnvazY0bSF8dnj6EFhW2l0x+UeJ
         uzBPunsVyf7R4v9FaScCagDIKBTQmaxXFWCn9MbmpKz9TYWD6p2QFAEfWpMfDPbuUfRI
         beZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796620507; x=1797225307;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jT3+Rn3wrbU3B5RFkVOgp7PG5v9BNBfEIZkNK+I7lzk=;
        b=VXk7rEAC5ejJMNYRUQYzRjTQpdrB41+rCyfmr0cU41524i1QIYJCWDaElphk7vERyo
         6GRHM6Eoat8u6pV/peN3mIrAhmC3cIdq/yU6b8bhgUcsCyAjW//6MMn4afZi70RHndb3
         oJpA3NLMGb7n0eX97w4M0ev+mqbcER90pKqvc5Sb1FILy3DSbxzRFUWnOHMYPVDa3q4X
         iV0TKU43pECKl3E+W/7YkRoCCdUpqO2hLX8mB2fyC7FvMeO4Oge54tuSlIQLCutaqsyg
         N/Kn/eFWxxN8srdze3//bYV6dzJfgoSkM5GudT1g1zpOh13D/vbZfVCKznm/chQChOZZ
         TpDQ==
X-Gm-Message-State: AB4q+uGrReuBxPFg6oklongjvDMNelUGJQBJU6mvCoRRTRGvk336csrH
	3TBi451JAVsCLJZm7o1PUbB3q0nQyRFbLShks7bD+bVN7lvORy5E6RGO9HsXvQ==
X-Gm-Gg: AZFdTZcQ/a3Qnk0s5rlN/mKuLIWXP7vrRmpI26cT8D44Wnu39QOWLtddlm2ebwnQ9Ay
	QacShYEp2GPPuN/VGHpwTWMhXhF5s42ys9ey/kCnaFpVzmb62SBMhsv0O0cH0igBiff0/HlgW+D
	CPcEMf6+6uvT4bGDP8yJ/511fJRG0jPk3yYpo+zAojT0W8ZPvgaReJRLHYds/JC5glpPOvrjS+w
	IOzt7vQMzi6XvXRcMTFgM5BTiU8MitAtdEHv/wI2VHnEG7FCkSLYdGLxRvtxhk2g8l1HUlJTrfY
	4TWQkti0hsCvjCqln0yyB5bnQC5jXpmX00Uhl9UvypUXXaist1kZ/U5i0C2nfaK0A+6Wa3/fITV
	Bqs6msjPiA6FCfMrSQwN0yMLbtTa9OBcwqFdD6Qem14ukS4MEvnd9MlwmAo0HX0Y8j23deGb2Zh
	UWN84maI07/jZk5L1SkF32N6HEG+4AyqtWE+ypTWmll2bW3EvPLamjb1w+3E70ozLLaSGQyftmg
	zanWmK4A2Fze1o8VQVPJvvJWPASlqNLGUyhPDDRSJyhpfjoWhEXBCBDnloj2O++R1O5iD/PFz/f
	pl7PLcfn5G2pqTn9RYJ3hfr81Tc+8YjFB8dV0u67ueNCn1ImEqKoml4jlhWF7qJedq2+GmaWC3j
	QwMGpavlFcEFC7KzxVOXtO9bN0/nQbv2WzHuemDNgENf/ijI=
X-Received: by 2002:a05:693c:69db:b0:387:4c2a:ecf4 with SMTP id 5a478bee46e88-387521b31e4mr9627718eec.41.1796620506612;
        Sun, 06 Dec 2026 21:15:06 -0800 (PST)
Received: from l ([2603:8002:ea00:6800:afc7:9d8e:ef11:d35d])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875207ac8csm42120493eec.2.2026.12.06.21.15.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 21:15:06 -0800 (PST)
From: Dave Seddon <dave.seddon.ca@gmail.com>
To: netdev@vger.kernel.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
	David Ahern <dsahern@kernel.org>,
	Jamal Hadi Salim <jhs@mojatatu.com>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH iproute2 2/2] tc: fix double free in class show -g in batch mode
Date: Sun,  6 Dec 2026 21:15:03 -0800
Message-ID: <20261207051503.1679950-3-dave.seddon.ca@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261207051503.1679950-1-dave.seddon.ca@gmail.com>
References: <20261207051503.1679950-1-dave.seddon.ca@gmail.com>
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

graph_cls_show() frees each node but leaves it on its list, so the next
class show in the batch frees it again. Unlink the node first.

  ip link add d1 type dummy
  tc qdisc add dev d1 root handle 1: htb
  tc class add dev d1 parent 1: classid 1:1 htb rate 1mbit
  printf 'class show dev d1\nclass show dev d1\n' > b.txt
  tc -g -batch b.txt
  free(): double free detected in tcache 2

Fixes: d954b34a1f8d ("tc class: Show classes as ASCII graph")
Signed-off-by: Dave Seddon <dave.seddon.ca@gmail.com>
---
 tc/tc_class.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/tc/tc_class.c b/tc/tc_class.c
index ff0eda9d..6f032147 100644
--- a/tc/tc_class.c
+++ b/tc/tc_class.c
@@ -290,6 +290,7 @@ static void graph_cls_show(FILE *fp, char *buf, struct hlist_head *root_list,
 
 		fprintf(fp, "%s", buf);
 		buf[0] = '\0';
+		hlist_del(n);
 		free(cls);
 	}
 }
-- 
2.56.0

