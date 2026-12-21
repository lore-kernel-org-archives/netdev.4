Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797897390;
	b=FE9jO9KqHnlD/ZxDBTxGKXEunZJ21hko9UHee4IwucLAVCpkm9ZCCJoHWPaFQip5PgId
	 Qls0isLcoIz2Ha8D75Eclm5v5hD5VgrqpRoW6P3aR7j1NoOFPE+v4j7NVokXwVY4elx1+
	 QkNgKR4/w/AyjrGF+SE3tIlpe/w9Wm4ru/1ro/AOVsvJezMBf4MJvht7zKmPyEPu+/oa0
	 8PkYVSK7sX1W25TfeFU4I5wpG9FY1bzcWwLPw0oPMAZ+rsOIPF1r10YcIzXI0aR4fpk8W
	 32lLWGu0EuWLiSjMbbxek4tPR7QH1fJFR8WsZw+WjU4nG5hI5MQIzQ63R3MydJ/0sCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797897390;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ekcjw0wyukNfox7IjpRbh5M8GyaIQP5JKhWL8IC9mZk=;
	b=mDN9VHlh4W8miLe6W4chKsK8C2ornHHX1/oXfjjRdsegDsod/Mw2091dApTdYeZUQ+ef
	 vXopP2jLX95Jdkjyv0lIQcFvbetReh3zPgYZNQHEqU8KD0MRCXpipfTZns4Pg2YaGAjXB
	 gW6x+n5u5HiTJQu9UAcQKLcGNYkefP4uFVUwiCNvxJ1njA5oUvXHI6fG28HEYLOFkDWGq
	 jQCB18XA5WkdmhYPokEmXqzW0gmZwcikpTwEXocVDdFt3u4ayom+4RUi5FoxIFC8pHtuc
	 mIzSNLVo6ykN8DH1IyJ/uxeHq/lhyBxVZYiJEKNeuAeVhyhPECI9prz2gJg9ZdQb3ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="pVykQ1/0";
	arc=none smtp.remote-ip=209.85.167.170
Received: from mail-oi1-f170.google.com (mail-oi1-f170.google.com [209.85.167.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C8A8606A333
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 23:56:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C8A8606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pVykQ1/0
Received: by mail-oi1-f170.google.com with SMTP id 5614622812f47-4ab8cb2a6e4so131338b6e.0
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 15:56:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797897389; x=1798502189; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ekcjw0wyukNfox7IjpRbh5M8GyaIQP5JKhWL8IC9mZk=;
        b=pVykQ1/07T1+BxZ/0OS7pa9k9WX3SrsXxGmEsm1q17sKQquhF9AUl12DQpNNhZjFKU
         9hulumxOLTnHqxv+T8YH3vhVAHq48uFIEoUoJ0cYlemUvpzheMSv4wPDSTudMT0O+0Wi
         LZYqMPxtrA70+G4bG1TijUFXScD9JAVKRfGlT2oWapoWUEzoFoo/k8EeJeYq0rTCj838
         7LI4F1I/PdXBR8qi4SbJJur14ZlodG1MtTOU/p1Uf0IX3QQlpfMGcTLNY62BXw9/EtXJ
         ADcB/hnalxF8RiGHVhlE0asKkXTRgrdCLsPvVc9co6+q5sT6+QupeeE6JeYeHAu0HeZ/
         HfFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797897389; x=1798502189;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ekcjw0wyukNfox7IjpRbh5M8GyaIQP5JKhWL8IC9mZk=;
        b=bRiYDflurnwaYljG91PeQmRrtiPGlz5OjxASruA8Z6s0Gl8XPfp7zWQkXuY4aE7Fid
         qNgaYbSiDTLGG3PVn45EAFd7hLG4LTxd64gKtUftqxKrKC+xCQOhTryxlZq8SMdY59CI
         d/g6gN4/wu86X0GHnjGLB/BbVqPecc40a30IOoLUVFyKmzRcfeXNnNKGBJQB+ChG0uTS
         aqAqwNtiZjdInBeQP/HimyHFTy5xvLUpyULkL4oKowf1awKPnx+DuRLCLnqkNP26mndd
         yhaJnJQRlZq1bxoAadqfiIuD7K73zSMMi78ULmXqki1Hrw1kX132+d7XSqjOv72Ttt9Z
         JEUQ==
X-Forwarded-Encrypted: i=1; AL+hErHfPaIa415B82+7unaqG48awtjcs1FKgRCHvOquLCJ/odVW11SZdbuhSmIC91EyeTYEqXguZzg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFuHyQC6b2esYkubPhxqJ0lg+fPuqnWW05Bjb0hOjnQSoLr2+He
	3mhRRvTWqEiLN68uVifnQwe886J9v9OW5Z3Tl1MWSNbb+YxMrv7woqC/
X-Gm-Gg: AZFdTZd+R7hj4QpRUbZvQxndiWAXByjdo0qgmJIJPkd/t9TrP/c1MYEMNDwl4BA5VXG
	FYzdS06Pj8rKcUO8AITY1XgfFshjnRc7AcO8eJc4eH+FLpNWdr9Bekeqoah+favIZfms8RDS3C9
	9r2k4RTkQJEV15lM1Be9M4GQflzJoYLIXxN/TkmRZBd54LKWnXk9DjxvUhSC9dFxFJdhTLV/r6U
	ZCaJHP90CyWS/norpjgzSdszZkNBX2O4Xx8XetJs53PdYGtIDpctxV2RaPvHao5rbyoIrweLs5R
	U7fKUGAmR1AzHW1YDhbWx+XQEV0gNYIs2VVV3EGwUPYB2k6rKW9SLpF06NyAMJOwoBEAmunZKa6
	mJzUTRW/+KtzxEXi88dcpeRfGfPNmq+Xf0RCb6cog1+DhGjbnI5y9cXLjIltTIf/fe2QQEySV1/
	jLoCZyd/uWnC/i5pNeM4v0GUsQ9DsTXPQl8UIxxbfxCSwQyciBKRV6q+FLhfW92NMGbCt0w4/4J
	xfcVeylm6+MFiA8QExgowhYmjYNru2mPzrGBvHxH1M6m2kALNW1gqeZ261tpcFpneu2MXN/5AI1
	PsFrzCWuLJRCutqOCtPwXpROWV6ECezAYfj9VBvOqL/689AmiA2rmXlrUWcY6jGema7Rut6i0Fk
	LduxzMZmBgUE1x3akZy0NeOgF1bmxaZVVXsai8aI=
X-Received: by 2002:a05:6808:2209:b0:57f:d85:2393 with SMTP id 5614622812f47-5899a08c60emr387747b6e.8.1797897389213;
        Mon, 21 Dec 2026 15:56:29 -0800 (PST)
Received: from Ai-Server.localdomain (131-193-35-125.cs.uic.edu. [131.193.35.125])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-585664aad72sm5898940b6e.8.2026.12.21.15.56.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 15:56:28 -0800 (PST)
From: Luyao Bai <bailuyao1997@gmail.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	Jacob Keller <jacob.e.keller@intel.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Ahmed Zaki <ahmed.zaki@intel.com>,
	Marcin Szycik <marcin.szycik@linux.intel.com>,
	Simon Horman <horms@kernel.org>,
	Sridhar Samudrala <sridhar.samudrala@intel.com>
Cc: Alexander Lobakin <aleksander.lobakin@intel.com>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	intel-wired-lan@lists.osuosl.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH iwl-net] iavf: fix u32 filter leak when the FDIR filter limit is reached
Date: Mon, 21 Dec 2026 23:56:25 +0000
Message-ID: <20261221235625.1020881-1-bailuyao1997@gmail.com>
X-Mailer: git-send-email 2.43.0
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

iavf_add_cls_u32() allocates a struct iavf_fdir_fltr and passes it to
iavf_fdir_add_fltr(), which takes ownership only when it links the
filter into adapter->fdir_list_head. When the flow director limit
(IAVF_MAX_FDIR_FILTERS, shared with the ethtool ntuple rules) is
reached, it returns -ENOSPC without taking the filter, and
iavf_add_cls_u32() returns that error without freeing it. Every further
u32 offload request on that VF leaks one filter. Without skip_sw the tc
command still succeeds, because cls_u32 then keeps the filter in
software, so tc reports no error and only the driver's "Unable to add
Flow Director filter" log line shows that something happened.

Free the filter on the existing free_alloc path when
iavf_fdir_add_fltr() fails, as iavf_add_fdir_ethtool() does.

This was found with an experimental script that looks for functions
that return the result of their last call directly although an earlier
failure path in the same function frees something. We wrote it for a
research project that turns review feedback on earlier kernel patches
into search rules. The hit was then checked by an AI code review agent,
and I confirmed it by reading the code.

I have no VF to test on. I tested in a QEMU guest on
v7.4-rc7-58-gdb76e4b3b62c with a test module that builds a struct
iavf_adapter by hand and calls the unmodified iavf_setup_tc_block_cb(),
the callback cls_u32 invokes, with TC_CLSU32_REPLACE_KNODE requests (one
IPv4 destination key, drop action). After 128 accepted requests, 8 more
were sent and logged one by one, and then 20000 more; all returned
-ENOSPC. Without this patch none of these filters was freed (2792 bytes
each, from kmalloc-4k): over the 20000 requests kmalloc-4k grew from 288
to 20288 active objects and SUnreclaim from 11692 kB to 91772 kB. With
this patch each one was freed before the call returned, and kmalloc-4k
stayed at 280 active objects. Not tested on real hardware; there the
path should be reached with hw-tc-offload on and more than 128 "tc
filter add dev $VF ingress protocol ip u32 match ... skip_sw action
drop" commands.

Also build-tested: x86_64 allmodconfig with W=1 and sparse (C=1), no new
warnings.

Fixes: 623122ac1c40 ("iavf: add support for offloading tc U32 cls filters")
Signed-off-by: Luyao Bai <bailuyao1997@gmail.com>
---
 drivers/net/ethernet/intel/iavf/iavf_main.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

The fix and this changelog were drafted with an AI coding assistant and
checked by a separate AI review pass; I reviewed the analysis and the
change before sending.

The test module used for the reproduction above is not part of this
patch; I can send it if that is useful.

diff --git a/drivers/net/ethernet/intel/iavf/iavf_main.c b/drivers/net/ethernet/intel/iavf/iavf_main.c
index 4de3ea8525b3..e5b01927d435 100644
--- a/drivers/net/ethernet/intel/iavf/iavf_main.c
+++ b/drivers/net/ethernet/intel/iavf/iavf_main.c
@@ -4344,7 +4344,11 @@ static int iavf_add_cls_u32(struct iavf_adapter *adapter,
 
 	fltr->vc_add_msg.vsi_id = adapter->vsi.id;
 	fltr->cls_u32_handle = cls_u32->knode.handle;
-	return iavf_fdir_add_fltr(adapter, fltr);
+	status = iavf_fdir_add_fltr(adapter, fltr);
+	if (status)
+		goto free_alloc;
+
+	return 0;
 
 free_alloc:
 	kfree(fltr);

base-commit: db76e4b3b62c3466ba829ce49da26324be6ae1f2
-- 
2.43.0

