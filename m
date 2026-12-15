Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797301415;
	b=EKPqV8JyyMB7D9aSkP8+wSZ0M+UPhgX1EaCBv/4NlLnX+fXU4/CFNsBPlU6FFvzodywt
	 WTOPOD/yWn5brXDHjJIclE/kdNEDt/OL424ppkv29G66IGyyNCUO8hg2MUYGgy6OeInFn
	 4q4oGhxX8X14dXaAukmGvkNJDtZOATl28iu0SAM+vF8Ct4AN1ojvIiB9ze84O8y0KM/UC
	 +3X6YyI4D+b8011my13U2pJUwJEt38Sd5lzKzkyLCVIv2U21GyYdiS/cbKUxnPAm3ru2d
	 gTborhZUlU1JKp62K6m5dRFilsKZ2IhaPTdg+nNu3CVnN+T3jRvqZZXUGCQy5TDCqeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797301415;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=M7qTOV4H+oh6M+dfp3Wla5KlCrMkwJ+OsL0VLyQFAzE=;
	b=wUndhxHv80dk94MxQrnVYCl8VcPpRmrxj1UoH6BUsCaQKrGM6x205ks8jEuvd3FmvzZn
	 7PpozDnwDn+ZGN944cp29X/1T1VlfQ6Pe+eADS8/0EO5GaqYK5+LEKSbrAoGpzfs/sxRJ
	 f+zkIN08fCbdK5VgwlXBmPdNaKtM8dnBhen6h7YGAJ78UlvnlCVfLz0DQ8x3pSaZ4lJst
	 EabVS/C/f7s1PHy3wzxx8pX57X2Kr6/atqYUYBgu3Qs7091EEvYRxQrH1l/dMCsdRc7j0
	 DDXu7DhxiM7ZWB7MVZyQeeOH+XtGSRXceOVb1Qx8D20tvNWwvn15k24b1Rguz7uNcDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kPss3u8+;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FFF0606A31D
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 02:23:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FFF0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kPss3u8+
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8b4c8b51b58so155380b3a.1
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 18:23:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797301414; x=1797906214; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M7qTOV4H+oh6M+dfp3Wla5KlCrMkwJ+OsL0VLyQFAzE=;
        b=kPss3u8+Qp7lBJYJBkgzwnXBAKO0vrorsbN3dxOrGDwCU4Fxp23idnRbrn9sCu+ziJ
         u4EgJPo2i8DpSfvdF9nclfqYywMwnxxqwC7jbr9JDRcKy4GEeaFPMsU/pBRqeXIptLik
         ioebgOOThaqr39FcMCSVL0kMv1Xb5/TcXCgIHx/J60Nf2BIl68chiy0HFC/dFeaneT7P
         sQXWIbpsTgKHYEi1s4FwF/BIShy1g38BPQ9NXg2+6VigQkmKlaKv0tfiyKaeDFWkd+Ft
         /gM5k9cZ7JpfKiQUGpnV2XWYfxglRL73pX8zVVFgeAhsg2aCtHZhLdRLEdCxh8ruZQY4
         nf7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797301414; x=1797906214;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=M7qTOV4H+oh6M+dfp3Wla5KlCrMkwJ+OsL0VLyQFAzE=;
        b=CDL/JU9/bfFp3qCNQcieL7EC5aby2uvbh0cE0dIIi3j390EWMlyJEjK10VizF5DO/P
         YFvI/X/qUMrE8zT3wWI61yNaRRpEM7aSvvMvdhRZmG8ruyg6xcsOlIiDvFwFUSegaOTg
         ckeGHL0ECRiVrqYbNW5aggL/HbVLEryr3FKbk83ieu20cK23Yd3V2+T4+F3Ii7jwJOQA
         a9iNCFvGAxgcfd26c7GCL5ykWsna0cNUsfNB5YJOBVGivJSOw+Oq7R8R/LOB2Hl48Qqv
         zm1NO4NGNSJrQBjCMIUvlJPJJyCV2f5AYJOI3L64tunl+7Eymw0llh5e4PE6PWVuUYVc
         Q/bw==
X-Forwarded-Encrypted: i=1; AL+hErHmeHDTn4GtBcp0u+3N/Qz/qXGo+u13uj7RWrEWEye/SUPgWtq7LT+BjeprCUX+tAnt84PzOcs=@vger.kernel.org
X-Gm-Message-State: AB4q+uECp6oxj+j70lkh4MRCerEU0Uyv4zGReoBP94D8ahToMih3OyBf
	VhYXu9R57Y5EqDpUKQ34Umm0Ko9UUbAhIgBQegYs6JY+9jOWb3LKhz9id1qy5ihYwbM=
X-Gm-Gg: AZFdTZewLcI6tpHipjMV2OFO92if0rFqaLusjUqsDmvVsv6bx4pqMQccatOKRnVB2ai
	f5ziONXNbEmDdGB6qbMavgyc4r8zkkKWowptnUHG7DZPdC5EeokmogKstp83OFnsG0S1hV5tXhl
	ozLP8OYacgh6CgI+f/nNwwIPEDuUFYBXt5QphqZSOEYjkYLG8581QessRu49BCrT8IxjZWJkedG
	nDaQ+1QPrXDIPMbad+p7jJiAiFWrIe9gNYat8O+Xpmi6B9oue90sOWAMp9ETRYYhsgiP9imgXQK
	lIPGJAWn2qRQGqiUQvwQrcF7iLQHiUfflpXc00V2szs+6PlbnZgQ2jm1UD7ACmFH7ckPpm8MtbX
	pqENQ5ys+oTQ402UX6pgEIk3ij2bJXH4Usnu7mPqUr4s9RiCSUfmZAVe6NvI/PwTXkoem3dBdd2
	PUvs24Ebl1VGPzJqNYoyvGZM7X13T6J7RJ82c4zYb4Hv8mCIkpgPGJ8G545wxHjxdSkg/YsURHr
	wDWpP2SSa6eBfwl/c3jUYVLa3SFucviDYlGVb4NIdT9aZTHmyvAOKykbD6WMZpXEJs5Oojv1S0S
	CVUcKtpOMP/En8nrRAPdb+nrNmXVEdnKgiLjpgaWc/LsfsLygSMEJHE=
X-Received: by 2002:a05:6a00:23c5:b0:8e1:4716:9386 with SMTP id d2e1a72fcca58-8e9eaea3b0bmr6565531b3a.33.1797301414151;
        Mon, 14 Dec 2026 18:23:34 -0800 (PST)
Received: from [127.0.0.1] ([219.152.236.32])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7970579fsm227770b3a.20.2026.12.14.18.23.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 18:23:33 -0800 (PST)
From: zhuorao yang <alex000young@gmail.com>
To: Jamal Hadi Salim <jhs@mojatatu.com>, Jiri Pirko <jiri@resnulli.us>,
 David S. Miller <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>, netdev@vger.kernel.org
Subject:
 [PATCH net v2] net/sched: cls_u32: balance hnode reference in u32_change
Date: Tue, 15 Dec 2026 01:58:44 +0000
Message-ID: <35c80f3904444a06a38170d715c25878@kernelpatch.local>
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

From e8b3b2cb7b9bc7c3fab6bc112354327d394a9807 Mon Sep 17 00:00:00 2001
From: zhuorao yang <alex000young@gmail.com>
Date: Mon, 7 Dec 2026 10:33:49 +0800
Subject: [PATCH net v2] net/sched: cls_u32: balance hnode reference in u32_change

u32_change() may drop RTNL while loading an action module. A non-root
hash node can then be removed by a concurrent RTM_DELTFILTER, leaving
the error cleanup with a stale pointer. Pin non-root hash nodes before
any path that jumps to erridr, and drop the pin on both success and
failure. Root hash nodes remain protected by their owning tcf_proto and
cannot be removed through u32_delete().

Fixes: e7614370d6f0 ("net_sched: use idr to allocate u32 filter handles")
Signed-off-by: zhuorao yang <alex000young@gmail.com>
---
Changes in v2:
- Pin only non-root hnodes; root hnodes remain protected by their
  owning tcf_proto.
- Take the reference before every path that can reach erridr, and
  balance it on both the success and error paths.
- Link to v1: https://lore.kernel.org/all/20261201075058.64049-1-alex000young@gmail.com/

 net/sched/cls_u32.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/net/sched/cls_u32.c b/net/sched/cls_u32.c
index 91f4e6458785..666013c983c2 100644
--- a/net/sched/cls_u32.c
+++ b/net/sched/cls_u32.c
@@ -898,6 +898,7 @@ static int u32_change(struct net *net, struct sk_buff *in_skb,
 	struct nlattr *tb[TCA_U32_MAX + 1];
 	u32 htid, userflags = 0;
 	size_t sel_size;
+	bool pin_ht = false;
 	int err;
 
 	if (!opt) {
@@ -1122,6 +1123,14 @@ static int u32_change(struct net *net, struct sk_buff *in_skb,
 			return u32_kid_extack(err, extack);
 	}
 
+	/* Non-root hash tables can be removed by RTM_DELTFILTER while
+	 * u32_set_parms() drops RTNL to load an action module.
+	 */
+	if (!ht->is_root) {
+		refcount_inc(&ht->refcnt);
+		pin_ht = true;
+	}
+
 	if (tb[TCA_U32_SEL] == NULL) {
 		NL_SET_ERR_MSG_MOD(extack, "Selector not specified");
 		err = -EINVAL;
@@ -1216,6 +1225,8 @@ static int u32_change(struct net *net, struct sk_buff *in_skb,
 		rcu_assign_pointer(*ins, n);
 		tp_c->knodes++;
 		*arg = n;
+		if (pin_ht)
+			refcount_dec(&ht->refcnt);
 		return 0;
 	}
 
@@ -1235,6 +1246,8 @@ static int u32_change(struct net *net, struct sk_buff *in_skb,
 	kfree(n);
 erridr:
 	idr_remove(&ht->handle_idr, handle);
+	if (pin_ht)
+		refcount_dec(&ht->refcnt);
 	return err;
 }
 
-- 
2.56.0
