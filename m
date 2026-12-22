Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797905296;
	b=tvS6UbYeq03RLgsMoA2pzOaAxAa1k5QJjgJT/sVgBZeG7+twdaR1ATVDdPrlTJg6ZNEI
	 4RJhx0X0FP6nBzKPl8VHuRpOKyhAYHT5kcunAhQ/yNIQRUDoeI268iJTzRBRHvCZNlGb4
	 2Qu2ilv4hzhBcUp0C9TB04hai0VynggGjkacNBXMNIjc0MDNNxhyvjLdtH4+AIlRU6aEp
	 G74t1hVmRB9VeqzxJu4TKQ6jdC2WldGT6NH8dW+8eQ+kWfsGRh1qVqm655ohTT3W8fW7R
	 rXL6AUfwEmEXyaYBYOGG1LsdMWAEZ/ZEajGMyEqd1BYXjKCoob6l6Bs/wWn7PyQP3Rw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797905296;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:MIME-Version:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=VWhl3O4E6ng5QiXkQ1ThCmGtZ/TLamKmRdXMRC2JYEM=;
	b=lGWU51IkYrmgoERnReA7cShvPEK9rjHQ39k7UCLntibXkVlvrQChHlqs466NMLEsJna8
	 2BFUgkvWWwNZKur3iGOWgeJSDIvM8mfdsS56XcEG+KB+y2/QS7pE+TxlcuQ/zOKD+sRjz
	 AaLL12riUPUJGAO11QnKH8a9R+unTx64JGMwvVdWMRyORfYhsooxtHi3V5AkGTao0bLvE
	 YQpJCnB+gW3sg+owcy79egloRQcBkuGbKHhovnauxzzSBBL7vFVrz1M3pp//Sz6YmeBAE
	 Ax9+JmXsvGx/J01vmGSVKrkDHsCA/0twTvpqbtjvclwxNljI+dENm/q0yL7KSEjjn2w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xb1Oj9Kj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05E2C606A334
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 02:08:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05E2C606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xb1Oj9Kj
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b5d60183f9so288885c88.1
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 18:08:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797905294; cv=none;
        d=google.com; s=arc-20260327;
        b=ZCqpnUjjXNpg0TtOGPH7t+SAZ9icQeDFJQ6bfffegqabyRendIKznWhIxkDHP0Kfxh
         YjkJlzeyg2H0+bEXyA6l2MdY1PACgglQzNfecsanrW2qtEBLHdunKTHfHTbn55BvlwFM
         JOkQvvhNZgD+q2rXF6U5ZxdNwDK9ODPpnR8/nALv7TTiXxuP7+kV6W2nqXGq3L3+H+QY
         iXC/AtB5W1flw0tRaWKIp+GQQW8EFgpA0Djk1zGZQFHXu7w3CLvPHc0XdHZwf6uVNd8I
         X9HI4GpJ1Fw92IumyYXui6B4Yy5OsCp7YEXZhwIar/IAPmCZT/eWfw72763w09QMdvT8
         KL6g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=VWhl3O4E6ng5QiXkQ1ThCmGtZ/TLamKmRdXMRC2JYEM=;
        fh=SG3rzaV2uBA0YhZnmxpnb9l6pqjhjsT43QL806qQOQ0=;
        b=nSZ/MJ9rnxmIyhHyxieY+YUjHUwCsOfKMvkEpsXsxr2NkqHhskvOvZrvPE7j81+hKn
         DDGaM5Fnf64YGOgXA7sb/92iH/QYLMknxV9uGUvFqry47lJ186FRmpnqFoCl7ARVyZDW
         l8OuV0X1M+KWvyS+31E5ivX1zKsWUGw5rKL6UPzKJ9Cmg/i1In768w38CgW0PJc363A6
         FYRUf0bBBZRiezIMBmpx/W7HJrJNwf/YEaikUhyFSEUbrvGKd5CIWySyCNqAE52fyeSY
         MxKswdMb6A3y6HWtk37EOgAT/I+Z7CDWkDlEYFWLgkRXuMz8wMscQI2gcS0xP6uPcOOu
         JmrA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797905294; x=1798510094; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VWhl3O4E6ng5QiXkQ1ThCmGtZ/TLamKmRdXMRC2JYEM=;
        b=xb1Oj9Kjk6KFuO06REnXhoC2wNbV7ksDHtVimf+mkpLei0B51ytMQOKLwVqN2B737G
         XK9SRH4zAY1Aqaj6Uy2o1M4+7SgZ2G4NXtdNGUypW8w9X5Q4qpA9anFN2W8LTprb8uNR
         JkOfjvLlPPVE4sDOBtWYkCHjYzWQhTAhgjG4AmorA9Ru8pvw6SxxiNxeTSTemviWfo6o
         MRbbCvcAYWaqgCW8fhYO0/GebU9nocS04hSTI8t1RqbJB7nvsDTf/tkwSbvgRPrW+lLi
         nlWfkNav76c8eu4EdHGZmtSBIX0j9TOYW5p3fzeUg6k311ybNkG4EKmQWSbsJ5DGkqOr
         BkYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797905294; x=1798510094;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=VWhl3O4E6ng5QiXkQ1ThCmGtZ/TLamKmRdXMRC2JYEM=;
        b=eyeUBENisjMG5LMvfYzbvMC2O6G+qNWhfqQOxsk1FwNCURrivJTPbrjuPlxevrTYPH
         KVELUs8X0XsL6qyuJ8Qee30iGKtD158/oP/NGxRkQ5tyqpxQEdzKExryX52dXkru+pPi
         ogq29riYgED6ubbse+vjR0M7PNQlbB0xV8SmkUU8jPtIK5VVuL7sqAJd2VDaNGCOZ1gb
         YZPTbCjOoQ3IBsKQbrolcw9XFEcJBtKtGHD/8EhnKRdaRXbcE3CPYx/ho2Gh0GchsV27
         b5N4qQwQQEhlda3bxYjaZ8rG+hnJsK13NwqWvHDSTei8VQZIaE+oy8XSpiiydw9rLvl0
         CxSw==
X-Gm-Message-State: AB4q+uHUqc70SH3gvxvGY9LFThHcqrNbIgELS0xvxz/9Fs2UMqIYhxAP
	IPCOgPdZl4+Qd4idt7YWe1x7UTBrkh5NdDzplxK8bUa5G73vEuaxCNiIN5VX6uQws3WSblpxHfE
	75K6FFcp2e+5NdnzCRScxq3acN8rN9IzlOeDiP78=
X-Gm-Gg: AZFdTZeNM99IBE4UJFTqdCU5SspuQxpyC5jkXiNc4/wfpbcs1yeSRDnm49B4mED/q00
	YVSNCwKqE7gpbYIU0oA7wWGrI/Ujj/RLaUBE3iZDSn/gcHrgAp9jqCsnPooWRQ5fCyYSYgndhaU
	ReFu1mbbJYf6XIh0f7u2KfGlRGtJ5I0PhpvNK3C8lNMP2Cr65O6OUSNLm/g8e2G7dnnBShFIrtV
	F5iChlgJ7c9klPa8f866VRHdEErQVHF8clvofXfhelMV2Sviy++5bkuGDydolvfv1ajluSvFj9i
	lpbxif9TxoWVqRt5tgrEKDP/KyXxP/5ohVZVNV4ftX/v14Z8vMx6vPOk53+f0Ey3LpwrIjEkJFB
	TtAQmt5l4ZjaBCweVInhkGpNJQOHmBX0h+UWEwBI/TzbZbRi10jLO9KAtXsqjKSIdTpsJfN9Prl
	Xfh3dApBHYb38=
X-Received: by 2002:a05:7022:b186:10b0:1a4:4194:fc04 with SMTP id
 a92af1059eb24-1c9b96c9116mr499774c88.28.1797905293932; Mon, 21 Dec 2026
 18:08:13 -0800 (PST)
Received: from 407408718192 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 21 Dec 2026 18:08:13 -0800
From: Hanyang Zhou <justiceupholdyqm@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 18:08:13 -0800
X-Gm-Features: Aa3M54pOgisKo6zkZNZA8v62sRLVSARrlQthDtUGByD_KnIY-sY8SR0hGkzgG-w
Message-ID: <CA+TLk-6xLtn=O2+pTAEgXi4sgYFfnamd0YNdZ4sfHpjO_CgZ6w@mail.gmail.com>
Subject: [PATCH net v3] cxgb4: fix unbounded ETHTOOL_GRXCLSRLALL walk and NULL deref
To: netdev@vger.kernel.org
Cc: Potnuri Bharat Teja <bharat@chelsio.com>, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

cxgb4: fix unbounded ETHTOOL_GRXCLSRLALL walk and NULL deref

get_rxnfc() implements ETHTOOL_GRXCLSRLALL by collecting filter
locations until the caller's array is full.  rule_cnt is the array
capacity on entry, not the number of filters installed on the port.

The old loop incremented index unconditionally and ignored every error
from cxgb4_ntuple_get_filter().  Past the end of the filter table the
helper returns -ERANGE, count never grows, and the loop keeps running
with RTNL held.  The command is available to unprivileged users, so a
caller that passes a rule_cnt larger than the port's filter count can
stall the kernel on a cxgb4 port.

adap->ethtool_filters is also dereferenced without a check.  It stays
NULL when init_one() takes the fw_attach_fail path, when tid_init()
fails, or when cxgb4_init_ethtool_filters() fails, while the port
netdevs remain registered.  A plain "ethtool -n ethX" from an
unprivileged user then oopses on ETHTOOL_GRXCLSRLCNT or
ETHTOOL_GRXCLSRLALL.

Walk the filter table once, bounded by nentries.  Skip empty slots
(-ENOENT) and propagate any other error.  Return -EAGAIN up front while
CXGB4_FULL_INIT_DONE is clear, as the set and delete paths already do,
so a device that is going down does not report an empty list as
complete.  Return -EMSGSIZE when the caller's buffer is too small, so a
truncated list is not reported as complete either.  Do not dereference
a filter table that failed to initialize.

Fixes: 27ee29936443 ("cxgb4: add support to fetch ethtool n-tuple filters")
Cc: stable@vger.kernel.org
Signed-off-by: Hanyang Zhou <justiceupholdyqm@gmail.com>

---
v3:
 - return -EAGAIN up front while CXGB4_FULL_INIT_DONE is clear, so a
   device that is going down cannot report an empty list as complete
 - describe the unprivileged NULL pointer dereference in the message
 - correct the testing note; the subject now covers both fixes

v2:
 - propagate errors other than -ENOENT instead of ignoring them
 - return -EMSGSIZE when the caller's buffer is too small
 - align From and Signed-off-by on the sending identity

Correction to the v1 note: the hunk context only exists after
8d90593fd539 (ETHTOOL_GRXFH moved to cxgb4_get_rxfh_fields()) and
ceec168d03db (ETHTOOL_GRXRINGS moved to get_rx_ring_count()), so this
diff does not apply to v5.15; stable backports will need a rebased
version.  v3 was checked with patch --dry-run against the
cxgb4_ethtool.c from net at 3caa9b7e43fc (2026-12-14), and was not
built here.  No cxgb4 hardware is available, so the hang and the oops
are verified by code inspection only.

 drivers/net/ethernet/chelsio/cxgb4/cxgb4_ethtool.c | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/chelsio/cxgb4/cxgb4_ethtool.c
b/drivers/net/ethernet/chelsio/cxgb4/cxgb4_ethtool.c
index c72c0bcd45c80..320f791292534 100644
--- a/drivers/net/ethernet/chelsio/cxgb4/cxgb4_ethtool.c
+++ b/drivers/net/ethernet/chelsio/cxgb4/cxgb4_ethtool.c
@@ -1801,19 +1801,31 @@

 	switch (info->cmd) {
 	case ETHTOOL_GRXCLSRLCNT:
+		if (!adap->ethtool_filters)
+			return -EOPNOTSUPP;
 		info->rule_cnt =
 		       adap->ethtool_filters->port[pi->port_id].in_use;
 		return 0;
 	case ETHTOOL_GRXCLSRULE:
 		return cxgb4_ntuple_get_filter(dev, info, info->fs.location);
 	case ETHTOOL_GRXCLSRLALL:
+		if (!(adap->flags & CXGB4_FULL_INIT_DONE))
+			return -EAGAIN;
+		if (!adap->ethtool_filters)
+			return -EOPNOTSUPP;
 		info->data = adap->ethtool_filters->nentries;
-		while (count < info->rule_cnt) {
+		if (adap->ethtool_filters->port[pi->port_id].in_use >
+		    info->rule_cnt)
+			return -EMSGSIZE;
+		for (index = 0; index < adap->ethtool_filters->nentries &&
+		     count < info->rule_cnt; index++) {
 			ret = cxgb4_ntuple_get_filter(dev, info, index);
 			if (!ret)
 				rules[count++] = index;
-			index++;
+			else if (ret != -ENOENT)
+				return ret;
 		}
+		info->rule_cnt = count;
 		return 0;
 	}
