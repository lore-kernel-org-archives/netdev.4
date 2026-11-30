Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796018307;
	b=oHmhQwKEcKKC0VMfShwp8DR9K7btdVXcvCh9/0W+uDHrcXc3XwnjaVot3dMX6GKZAGMr
	 S++KD5m2x7p27jiYmaaEahE+5ua7tBtIHVzqnSTP5jK7HHXFD1PCdRiDrvTOpqpwWRbDY
	 sqKZsHDkUL+gh+PPcqiz0NAyDc8/2OLE5KPghwSW9CDy/ToC8Xg8kyxQcBIyBHtD0NMmY
	 J5m9KRHU0wvwC5Qlgcqk5p4iovhwfieP8bEXLJZwtJGkI29dFJFW2PWtXKRNmfPvN1T9s
	 nczNw1SCWOJO/6FPH5VzC80grKGdd4ooxJ/d65BhHYXeQPm8vZ4XZ8addS3rffv5UBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796018307;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=FGw+GuWFY4q1fwKrolCVhW/WJE9ZxtYtJk0eTf7O0+c=;
	b=lnOR06j/yQx3ETQO/aEqHd8MIup0x3ZScVCdcdiXZ8WzELb6+UKLqxKS8Bp6M/BZt7Sg
	 akmleA4QpBLlC5aaIWz0VfUlKx2R9p7i+nkZrNjEBbMpks4r2KAksLySlLq4bYO0+hmpj
	 d/t5nXj7nEHVSCBGl/y8L3PNj543jMHhRW4ghLNRqtyNtViJtlx1L/j4iKPvRqxtDSWE2
	 XPnCjBk95gzhIGIe6Z0dTHCj+nDPPzpSJdcBhrMduWXNF1U2yhHh7H+zRZ31yQ6KWbkqZ
	 0w8tTCMg8VduwOnZw9PDk5trIypZXRjSs7QILXOH++H4E3JSsQ1d3Hj6xxhAjVA90DA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=FZmbTYYZ;
	arc=none smtp.remote-ip=209.85.160.227
Received: from mail-qt1-f227.google.com (mail-qt1-f227.google.com [209.85.160.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D99CA606A327
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 05:58:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D99CA606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=FZmbTYYZ
Received: by mail-qt1-f227.google.com with SMTP id d75a77b69052e-55ade1de0b4so116406901cf.3
        for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 21:58:26 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796018306; x=1796623106;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FGw+GuWFY4q1fwKrolCVhW/WJE9ZxtYtJk0eTf7O0+c=;
        b=lUe6DR0/rtoPHJKB2SmQQe3h/iofC01CxYdL+4hXSl2+MxI2AGB8sEELsCSRDCGBw5
         VsW1pCbqGXQityeWKXRg8qvF884VBQTSPaNQ2APAmMdmANpUhcF00ME972Q+qg/h5qqV
         IeK9QjdduCa96AMgP+DvMDqlWNy0SkRBlgVw4CKO3ECeo04xZEZe0hFdqbQHVX728YOA
         GWcnKd02ELEd25gYoPmTZLMStDgBe1uKpzNZqy0+gloOVHTfFzhbXqer1yo+bCd1+6te
         6SletI4nRBaCHy6naFDWkQYowSRFHQd82ZTkKFnM6e1MqAEFDlGWtVxKNy8rriiTHXhJ
         126w==
X-Gm-Message-State: APuU4Z8/pfR1aAFWqBsjYYa329VvfYIExd/Fz0H8nixc1rIEB/TDhios
	Zltmb6R8D10/uNUMEi90I70gih49bQ2ksX6hpopBofq0dSgUUivkC6NtozWTYTBMbeUD9mPOjEe
	53LFGqHDR4KycrsTWryoDKThj8sfiqmxmIFfgyZvxia+3E14CB/jZBdQHqvEC/XxXDF0fnwuLUL
	AIY79FYP0rQyq3LmwOuB1A2d6AZu6if8Cl7aeNTD1F+DlexiUP97KDjRXMMe/F4b2EGlcoh6l1Y
	XkRBmaT6g==
X-Gm-Gg: AZFdTZe0P09qzrgOu4p7ND9h0r32UK3fiGbE6xBQSGdUI5ECwRLZ79tNbxWdk6pyrKv
	XXYTvYJAfr6K2m90PUWtEJNDkfG77sPx6+6sMd64YhS7HmIuFUbLWXQlkrXoGmxeN0zD57Au9lT
	kOj3dkrWLvehsBa1cg/Jb+KgDM+fBfykIB7YQv7tLYCcozsNNyOTxJZK9Ac0wp2m+oVoS3V7vTj
	Km+WOrRSLUY+HL1AacnJ74ySJvaJ9krFJ6JgVokWiD3RFWbGtevZcZXKKwEexGYm/9xu49raxV+
	DqFYuB11ybE0Dx4ImiCH6IJYZpnkas1igQiHTKugiqinWMic+BBXQxrQeoj/vyFYtvByC64E18g
	BnbutP6OYJbjfU08HDFCmSOmgr29mFvBtcv6eCYnTHR+b6zLEqBhdHcPYoFSPuDWE08cbTmU/3b
	5GM/ov3ia0zGyPtNqYTOHGcloM8f/G9I90RAjR
X-Received: by 2002:a05:622a:5512:b0:535:1d90:ebcd with SMTP id d75a77b69052e-55d76a6f9ecmr653322301cf.27.1796018305872;
        Sun, 29 Nov 2026 21:58:25 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-123.dlp.protect.broadcom.com. [144.49.247.123])
        by smtp-relay.gmail.com with ESMTPS id d75a77b69052e-55d78811f48sm1940981cf.16.2026.11.29.21.58.25
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sun, 29 Nov 2026 21:58:25 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b597143a81so913130c88.1
        for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 21:58:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796018305; x=1796623105; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FGw+GuWFY4q1fwKrolCVhW/WJE9ZxtYtJk0eTf7O0+c=;
        b=FZmbTYYZykPTvToTPRgLjgOBveAeq9UkYpC3gWe7xeRQhlQ8BPOU7KrCTUKwjPZdyo
         7rjE64Jbo15ePt2ICPOshpOrWxxZ9rgy7rDXRVRNl8IXSJXyelJ0RWcK6eiKg3nRvZvT
         8itRxxooy2CcO0sg5TfbQkl6WG5QZ2f4qsesc=
X-Received: by 2002:a05:7022:b043:10b0:1b2:471f:c4c with SMTP id a92af1059eb24-1b5568ce1f3mr32950862c88.19.1796018304587;
        Sun, 29 Nov 2026 21:58:24 -0800 (PST)
X-Received: by 2002:a05:7022:b043:10b0:1b2:471f:c4c with SMTP id a92af1059eb24-1b5568ce1f3mr32950834c88.19.1796018303914;
        Sun, 29 Nov 2026 21:58:23 -0800 (PST)
Received: from H5-S1 ([192.19.203.250])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55684c85fsm111911159c88.14.2026.11.29.21.58.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 21:58:23 -0800 (PST)
From: Vikas Gupta <vikas.gupta@broadcom.com>
To: davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	andrew+netdev@lunn.ch,
	horms@kernel.org
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bhargava.marreddy@broadcom.com,
	rahul-rg.gupta@broadcom.com,
	vsrama-krishna.nemani@broadcom.com,
	rajashekar.hudumula@broadcom.com,
	dharmender.garg@broadcom.com,
	ajit.khaparde@broadcom.com,
	Vikas Gupta <vikas.gupta@broadcom.com>
Subject: [PATCH net-next v11 06/10] bnge: remove refcount from L2 filter
Date: Mon, 30 Nov 2026 11:27:32 +0530
Message-ID: <20261130055736.2306367-7-vikas.gupta@broadcom.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261130055736.2306367-1-vikas.gupta@broadcom.com>
References: <20261130055736.2306367-1-vikas.gupta@broadcom.com>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

A reference count was previously used under the assumption that any
context holding the last reference could delete the L2 filter.

However, going forward, the filter will only be removed by the same
context that created it, making refcount unnecessary.

With no reference to take, bnge_alloc_l2_filter() now returns
ERR_PTR(-EEXIST) when a filter for the same MAC/VLAN key already
exists, instead of taking a reference and returning that filter.

The L2 filter hash table is no longer walked under RCU.
bnge_lookup_l2_filter(), which also takes over the RCU lookup wrapper,
and bnge_del_l2_filter() now rely on the netdev instance lock, and
assert it with netdev_assert_locked_or_invisible().

Signed-off-by: Vikas Gupta <vikas.gupta@broadcom.com>
Reviewed-by: Dharmender Garg <dharmender.garg@broadcom.com>
---
 .../net/ethernet/broadcom/bnge/bnge_filter.c  | 33 +++++++------------
 .../net/ethernet/broadcom/bnge/bnge_filter.h  |  2 --
 2 files changed, 11 insertions(+), 24 deletions(-)

diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_filter.c b/drivers/net/ethernet/broadcom/bnge/bnge_filter.c
index a8bb441ebef9..6316f75ca36e 100644
--- a/drivers/net/ethernet/broadcom/bnge/bnge_filter.c
+++ b/drivers/net/ethernet/broadcom/bnge/bnge_filter.c
@@ -4,6 +4,7 @@
 #include <linux/kernel.h>
 #include <linux/dma-mapping.h>
 #include <linux/jhash.h>
+#include <net/netdev_lock.h>
 
 #include "bnge.h"
 #include "bnge_netdev.h"
@@ -13,8 +14,8 @@
 
 void bnge_del_l2_filter(struct bnge_net *bn, struct bnge_l2_filter *fltr)
 {
-	if (!refcount_dec_and_test(&fltr->refcnt))
-		return;
+	netdev_assert_locked_or_invisible(bn->netdev);
+
 	hlist_del_rcu(&fltr->base.hlist);
 	kfree_rcu(fltr, base.rcu);
 }
@@ -31,18 +32,19 @@ static void bnge_init_l2_filter(struct bnge_net *bn,
 
 	head = &bn->l2_fltr_hash_tbl[idx];
 	hlist_add_head_rcu(&fltr->base.hlist, head);
-	refcount_set(&fltr->refcnt, 1);
 }
 
-static struct bnge_l2_filter *__bnge_lookup_l2_filter(struct bnge_net *bn,
-						      struct bnge_l2_key *key,
-						      u32 idx)
+static struct bnge_l2_filter *bnge_lookup_l2_filter(struct bnge_net *bn,
+						    struct bnge_l2_key *key,
+						    u32 idx)
 {
 	struct bnge_l2_filter *fltr;
 	struct hlist_head *head;
 
+	netdev_assert_locked_or_invisible(bn->netdev);
+
 	head = &bn->l2_fltr_hash_tbl[idx];
-	hlist_for_each_entry_rcu(fltr, head, base.hlist) {
+	hlist_for_each_entry(fltr, head, base.hlist) {
 		struct bnge_l2_key *l2_key = &fltr->l2_key;
 
 		if (ether_addr_equal(l2_key->dst_mac_addr, key->dst_mac_addr) &&
@@ -52,20 +54,6 @@ static struct bnge_l2_filter *__bnge_lookup_l2_filter(struct bnge_net *bn,
 	return NULL;
 }
 
-static struct bnge_l2_filter *bnge_lookup_l2_filter(struct bnge_net *bn,
-						    struct bnge_l2_key *key,
-						    u32 idx)
-{
-	struct bnge_l2_filter *fltr;
-
-	rcu_read_lock();
-	fltr = __bnge_lookup_l2_filter(bn, key, idx);
-	if (fltr)
-		refcount_inc(&fltr->refcnt);
-	rcu_read_unlock();
-	return fltr;
-}
-
 static struct bnge_l2_filter *bnge_alloc_l2_filter(struct bnge_net *bn,
 						   struct bnge_l2_key *key,
 						   gfp_t gfp)
@@ -75,9 +63,10 @@ static struct bnge_l2_filter *bnge_alloc_l2_filter(struct bnge_net *bn,
 
 	idx = jhash2(&key->filter_key, BNGE_L2_KEY_SIZE, bn->hash_seed) &
 	      BNGE_L2_FLTR_HASH_MASK;
+
 	fltr = bnge_lookup_l2_filter(bn, key, idx);
 	if (fltr)
-		return fltr;
+		return ERR_PTR(-EEXIST);
 
 	fltr = kzalloc_obj(*fltr, gfp);
 	if (!fltr)
diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_filter.h b/drivers/net/ethernet/broadcom/bnge/bnge_filter.h
index ea1acefd70b4..372657cba43c 100644
--- a/drivers/net/ethernet/broadcom/bnge/bnge_filter.h
+++ b/drivers/net/ethernet/broadcom/bnge/bnge_filter.h
@@ -6,7 +6,6 @@
 
 #include <linux/types.h>
 #include <linux/if_ether.h>
-#include <linux/refcount.h>
 #include <linux/jhash.h>
 
 struct bnge_net;
@@ -49,7 +48,6 @@ struct bnge_l2_filter {
 	/* base filter must be the first member */
 	struct bnge_filter_base	base;
 	struct bnge_l2_key	l2_key;
-	refcount_t		refcnt;
 };
 
 void bnge_del_l2_filter(struct bnge_net *bn, struct bnge_l2_filter *fltr);
-- 
2.52.0

