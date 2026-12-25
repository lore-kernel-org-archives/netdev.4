Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798178242;
	b=GSY/GxZBJrncSjBdX7VdSeQunUZ5pfEd9r6HwQk7cHpC6GbJFsbOdJMrk7hHyfSjJ3UP
	 FDU9f5LD+k9JBFd/hIk/8fH3QCRXtT/DRDqOV+gNN5/o3L3uQyv8/bFC8dv2EQ/8Eifob
	 O/1uzOtPAX/skqBD1eOMlDhcTmZfT/tQFuENlgRiQjU1rQGFZn9JJi/NmGT5OjguU9EJz
	 YPDZJKohP9WjJZrnoGV7t4kvkednTuqeSowFhqPO3P3tmL3N1FQyUS3HKbt6kP+0dSOjZ
	 clwGhQVEFe1AUi2DUW3x6PxoHr+BBHe3kR37OR7IE2VLlGjbjP+Halz0XDf8ysMRUAg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798178242;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:MIME-Version:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=3U4NQlneganq83XMq/AAdaG7BjtLHhDLIMx3C1bsTbU=;
	b=gyqZDEdGeMl2tMnvYb2/0xTwmhyjDg2daDW1R4vOp2WN5ns+YdTtPVb9V+vj3bZTjKWT
	 iLKD4mGz/T5wh4eMuEdUPPMiU6Gb+0u0sZsSu2E11LMSoQsIyL56Wgl2R+odx4IvbmE9U
	 jx3j1ShHO2hWOeCf4SqdpLvifov6Blh++qYJlK4usVHtyks4Mh4fPKxVF+ieLQh2ynQkz
	 dSHnhdcnkEYz5BOuV5Ku9FFCxIp6gH/DMhoymn3ufOZSfuqSgBvmdaiFYlAXSIHDKIA0q
	 VHeFrzbh3YS5duaYIH7mSKMJCq9ApA7uFyeP3HclIcRkGvz3v3CrG8uzaDsypM8BD6w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OXQXCyiu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4E26606A682
	for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 05:57:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4E26606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OXQXCyiu
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1aefd1bf74aso3064939c88.1
        for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 21:57:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798178241; cv=none;
        d=google.com; s=arc-20260327;
        b=cjpOT3PbcmbIO0VnHYPCQmwd4JqWW0b6j7LimznHLNVWJ9/0R7UAA9VVSMcnu6H5ti
         fUchCK1GwRS9HrxGN4VWFDhaLrRoZ2c9hClKzwpFbo9mbaCt5OPUV1TC1BycFAq7X11V
         SRqN1se5mrTfOaA1L5j0nCN5r7gjKdm9rS55FQ8rmy2JcojFyf4jPlcdSepFSCF0ZHpB
         cDoMphV03Yc0AByfj2Cc7dSzRIY5ZQk269bt4th1+4HG5XphTc6pdnUm8zzUny2G7aYh
         YyCxKKDLtDclMuk3c8SJ2sOojsAZ6AZlWu3EOYXKCEzRRNZHR6q+mOyf77ZvrHL6IZ6p
         Xneg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=3U4NQlneganq83XMq/AAdaG7BjtLHhDLIMx3C1bsTbU=;
        fh=SG3rzaV2uBA0YhZnmxpnb9l6pqjhjsT43QL806qQOQ0=;
        b=q5ExXNlDD2ZYZUU5/520NS4lDq2y+Enmb3Gji/HPU1XPOntiOV4CFlVAb1dCd5Jna4
         EzMnMXJE96ja/o4+w0vVsmvAhSGs/MEJp3fUW1yuYv7OA4cu58QQpJ1m24XM3QEuspsP
         gPLUff/hd4929w5x8dQrKyosYHZoO8bCUtWqgdnCwuXwqVBYW+XFIDzTSKC0s/+MXmWd
         s9TIIk6BfxwSyCFlST7gaWOFtPJrUeXTAJjAJGiKrxs/ZmOjpbxXrj69+WZRj6erMa21
         nR6w9Dp5vOlP/htKzDQpLjRxPO5oNKkv1/jAvDIffaMYoW1PnHreIcV1BSYBS923S9aX
         /eRA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798178241; x=1798783041; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3U4NQlneganq83XMq/AAdaG7BjtLHhDLIMx3C1bsTbU=;
        b=OXQXCyiu0uaqXWD9EAMBr1YhBRTyCR1socWC+u/eALJphlFh1XQir39f/4Ufl5s559
         efVvq++zgdb4jqakMp7JE2XuciD2b5SIVVUXWBflhSxSzCqC6DBify4/Ui9lqJGnzf+7
         3EYNIsY/Qhs8AaHR83MZAKQ4emNzet+UWcM83rw57Qo6kCdGQo2xNeEjBKGt/1PinUcV
         yhjfqii9gx02TuBxGFeNBuVl7wj9Mu1LQt6ghcV1K1I3sQziFnBYRBylCEOC6Hk7bv9b
         q4BVaczdDQxR4KLG+c8kn5q17VWEZu5dVBe1fZIwGY71tK/0ZjuLKeWXLKylMo922QXl
         FA/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798178241; x=1798783041;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3U4NQlneganq83XMq/AAdaG7BjtLHhDLIMx3C1bsTbU=;
        b=gyGeMVY1Pcnxt2ICbQjonq5ad6HBxZGHUAqhEBQIWxY1EGA8W0+yx809YE3YZdZSQe
         dow2rrLLUWj1oNO6ghWl8gGGTAW3+mR3JofKdlY1kgSZwaqJAquPyNe2oAiZzSZ0F14a
         9LOXGJ+R2ThtGgkOuXlph4frR39/kFewhxeaHb3nv9sZh3dHg/WUjb/OTOCdvHXXvSJT
         /KThDfH27Dw1i2HdV5/Fjh4CvTTXQPgB1Wtk2B+NQDfrG4yxYVSKpo//KaE8rOcUDj6i
         rWcXeYf8eSMPiUqb6PdmkKhE0xNMlgEgQHQDMVXJaV9yIir7fYjmv0SKV5B2fyh9MU41
         u7Rg==
X-Gm-Message-State: AB4q+uG06IdVuSAb5q1bMSv0j7ih66TTKJWtUgx5m+P5uExPngm4nDUu
	e+ckWvWXZoEM6bs5mp3bVtPvP5YFELbaVPmvNjaXidj6Wd8CphJm3t9HbNxbNqJOCGGXY6lPvBn
	jOiaCclPuAlRQ6O/XsQHkgI2FerVhF4RruSJ8QBidSg==
X-Gm-Gg: AZFdTZc6e594R8PnTXTTXBTv099NPkoUrM9ozIKdzs4Y2pJ0juwWMf3M+wj1hTqVKbm
	w09Bc+tN7uCpxha8EXwTs3T6I3nGygXb7g6n1deFaPxgh1brDvMxEbb8hrRXWtWBWigMC0CLHkg
	M0Ys72fF0EzjYH8QM5OWzBhjx/iKCJHJFzQ26ZWrZbLb3mvS46BEceQ1kukhh+JcBegduP+VaKQ
	IJVo8NzPQ/9R7qPXzdOZu47WQbgLlKUDe5k1BoSQ0bAaNQHByiRrjvq76k6eMB+45ncehZM1kuU
	7yqxknfMXOtrmjoFKTXfeKOmSaHjF3kAHL0KBAm0mYJ4Nbwl35N1L1B3JmwVzG+A461DR2Cz8Gm
	2F1z0QzF9o0tEf914LB/evYuEWWRKHbhCkqEhDwCoLsUDeJplB44F3Q6+IK9lm64KrdHowtrZBj
	UGqFA+
X-Received: by 2002:a05:7022:b149:20b0:1c2:a14d:7ea6 with SMTP id
 a92af1059eb24-1c8b5f01f37mr11838593c88.6.1798178240869; Thu, 24 Dec 2026
 21:57:20 -0800 (PST)
Received: from 407408718192 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 24 Dec 2026 23:57:19 -0600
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
Date: Thu, 24 Dec 2026 23:57:19 -0600
X-Gm-Features: Aa3M54qFEnanqtO8xUPOUas5BLMDZAOWkH3ymf9qy3eFxgMxq3OyWlbTr3QPVkk
Message-ID: <CA+TLk-52J_AFt32wh+11eDmSn3_e4vkfCW=4mAuWiD3OfXF-9g@mail.gmail.com>
Subject: [PATCH net v5] cxgb4: fix unbounded ETHTOOL_GRXCLSRLALL walk and NULL deref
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
v5:
 - resend; no code change.  The v4 copy was line-wrapped at 80 columns
   on the way to the list, the same way as the mv88e6xxx v3 patch, so
   the diff did not apply.  This revision is base64-encoded; I verified
   a self round trip and git apply against the current net-next
   cxgb4_ethtool.c.  Sorry for the noise.

v4:
 - resend; no code change.  v3 could not be parsed because one
   changelog line started with the word "diff", which a patch splitter
   took for the beginning of the patch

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
ceec168d03db (ETHTOOL_GRXRINGS moved to get_rx_ring_count()), so the
change does not apply to v5.15; stable backports will need a rebased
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
