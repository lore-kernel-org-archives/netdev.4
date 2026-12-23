Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798022042;
	b=hRCOxBGQnpzUsd+BcnJZ0j9OcdJslg9dKQQAdC0ORELo3hFnVW5GhGT5t5AhrasVsVcd
	 7IMTXcbJcqvT7pBK8bnNIvIHymjfy5NmSlMRsYeChtq0J6dZ5bNMeLbbSqhASKQQVIumk
	 fKZQ3Ixczc2pBcSyAiZkA0psnQOM6qk3+nOG5gbacBQjZUu9qo49rWCHJT1YF+PGMHLLG
	 0ChC7tJtV3Z1iupmwe5kqs3DigbnxMpZoJ+h48oQcudnUbLh2ldrSlgGhMhSGwbrDip6E
	 F/ygDSb09ih5b25QpSs9hcCpAQ3xF+Apj4ypPfaVVdXlPbeloN+qdXPqGX51c6eeXTA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798022042;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:MIME-Version:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=NteW27HrEeZRk/wtTgnJVlFNg7SRxJNdynPwzFWM9nA=;
	b=LfdwkL0wd5BuGy/VUW//G022kpOMykvPzZ7wB9F6MdXQ1OzoPYusnH0yvshNt3PpkgxN
	 InqT9J5txhiq3SqxSdVUwu1lC5hERzYXMhzPDoOZjlm22sPDK0VzKcpbmO7S4ANeooLeO
	 PUdenBSrfFZooHUosvaTnpUY/0yPGjRswvOI+PgZgzENmclM4TBy2gcz7uE8MYEmN8cq5
	 vyPYmVvQoB2btnGPhq8/qhNVXYQq2c5H78bV3RK/z5s9RLA0rY9XyE8gEzlP18n25KpBI
	 grohixh82kgm3JQm+tEhJn2VdP40gG1c8lIQfziCaDrZjEH9DqDtBV+nXUQVQs4Dutw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GRpk8CGT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B83B606A336
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 10:34:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B83B606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GRpk8CGT
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1c00498b961so2799301c88.0
        for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 02:34:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798022041; cv=none;
        d=google.com; s=arc-20260327;
        b=Uqcw7aCcylqv2WOq2uWUzNKhRRo5bDbt/LwatgBJMf9ZjcSAcpKu80cKm2Qq/dIYCb
         Ip7O8EtUghNM7th/LoQwBzSZPqVluZStUAk+shHR8z8S27qR3COoji8AUs93T4UAfCSy
         w/Rtz7x5ImXRtaLO3h5vu+qpFyxZU1Qn3mFHPI5q4q3oFp3joTLyTzMmbk/M9w9XYzD/
         7/b8J/43ITPEl6G/vCj1V0ybT8649+vmolGyDTRfCAXif6iIyvYwjHHiuPQRHKt51ajn
         vdNi1dc1DQWzR1BjAmLhzDxfBGwL53o7GfJIXRCddl/7QvQhJjyxWle5reyZZ3cJkIJJ
         BDXA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=NteW27HrEeZRk/wtTgnJVlFNg7SRxJNdynPwzFWM9nA=;
        fh=SG3rzaV2uBA0YhZnmxpnb9l6pqjhjsT43QL806qQOQ0=;
        b=lnA0nBTwnl0rpdgy3pAtTkF/z5lFDrgNzrJJyhIweWuYKczsEUeOWi7pICuivBSWWB
         JZgubQ4jnk6Fq+bR/CGNG1OWGEjo7uzbKDw9Br6eWDIiNb1GNJg+Gwfe/FceNu5Mr0/b
         RRvlDUF83upR06rvodQvKrcKxfoQIFQ3jsFCRXHO6RXvTBTkDnu6CBlm10kvjQFZ85cH
         7J0duKp9sXxuUnJRcGNOgk0dIDjIcedqXgZJxuKvOUO68Y69N2L1OissI3XMTVyAri/e
         smOJPd3rLLFdth1SmOshkyDRFbenYcsL1OVADWBsyAvKp/2ujTZ7o2HMfw5XHmqI35fA
         Tpcg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798022041; x=1798626841; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NteW27HrEeZRk/wtTgnJVlFNg7SRxJNdynPwzFWM9nA=;
        b=GRpk8CGT7ITqghcMW7xgjRy6pU2FhxLCX1XMBnv1XpaFvjs/PvKrgLx21a+AXroUpp
         zMV3tJ+/n4HdJnls4PaClrFrX1f8pfO1Vyui/zwH0ngw7mQGnJqc0nT2TF9DfZapKcA/
         hU1z5lGRdw1sbmjdYQJQRNAbzM6D47TrayKdxKvu8VXrUXovFRC/+O//epXRoxd8dIsw
         QEw1Pe6Le5ejNHw9JQX66CZJsEFrpU7Wvt+rRu0XcDEtxsL/3poa658+ju5/llzX38wr
         iNxf+cvix88zmwhgdoQvejxUx5C4nkWfHiNHczjuDreKQTIcdXjihiIjjrA/Wq8WjfhW
         LjNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798022041; x=1798626841;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=NteW27HrEeZRk/wtTgnJVlFNg7SRxJNdynPwzFWM9nA=;
        b=S49wuJJf/kWka55eN2cm1/BDL+SMIFyB4kSENlSFFrqw4Dm+6wm06fWrPL2rnzDJgA
         9ib486FLiw7Gexf3gqg84WbOEi497j4BZy+nn6DnXP1bMhu0IIiKv4hH1qtRd+RWxqWT
         4IYKS4FLCbFzaKK8FpESfuTL1iazopVOwoEtMAc1B+YcYJ5HbtSvzLtBS+zV34xoGBpu
         ndLbXr9ITBpY7RJy9ihGm8fUKVFUvPezsjCGiILYLJV/G8UxoSqmAxzgL+udpMm5pC+p
         Ozh4J4uRiFpdz6UsMWycS8C0B5Pa2VEJKZEDMKkvnBd2IUN4m5wncrnfPdiQTU7ElJd9
         +fAg==
X-Gm-Message-State: AB4q+uGJAcIZyeWqi1b2ci6ATe06noVERuKw2n1Kb9TQooPt2mr7Xytw
	bDqUyhObwOeusub1CyyIqlMw63Ly81AWmswfjskvjbJkEvfyQewLiB4qimUz2ZumdHAyUu08GqP
	X8EPyQbGa9nLrsD8C7XqnTY+PNY4UHhLu7mz69IU=
X-Gm-Gg: AZFdTZfpFceo1jkHejtBuuUi32HEqwiG9cMlULmXpawWgacIQMokakBcnOXJH/XBlrp
	GHzbpcAkwlmyAoAkvARvZb8O658RPQQXMDzblovsI9vC10ExEMme6Uw1QxJ7CMscGhbXMTYJ0In
	G4t/k01OXWqEHQ15xDAdc238tYZZKgW8nRp3I/lNYmjjHZ+flhSs/Rqqxs4+DQapkPaQivoLsIX
	LZWCbfDtm8F2o6XzF9Za93KHVpA99KEof9RNtjoOqpvAqFWyGOIUTXI1xOVPMwzANti9nIDHrhC
	v+pZW/R/EE9GbrEHm7vaOKKBDttgXwLEIwDSWRSJ+/q/I1mQzISu2oYgSqWRDuBEKfZJ846ew4X
	1mYFiSTSmMSsTolaw1YzI6OynchYMpwluUPjRItwaQIvN80pAGp7Vg/rGegyASoay7A94leWMqz
	vXPAPB8UrHwS/ukIMXmgxObYN5TQ==
X-Received: by 2002:a05:701a:cc81:20b0:1b6:1ed4:a11 with SMTP id
 a92af1059eb24-1c9b94db820mr4544483c88.28.1798022041110; Wed, 23 Dec 2026
 02:34:01 -0800 (PST)
Received: from 407408718192 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 23 Dec 2026 04:34:00 -0600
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
Date: Wed, 23 Dec 2026 04:34:00 -0600
X-Gm-Features: Aa3M54plsVQd93UBdPCEcRrAQdATgtrwFAzmzADvdB-fZMTeWpHYM9j3IoJLySI
Message-ID: <CA+TLk-7m307apoFun8-3W6y0zs=wkstf5fSDLymD_JR6rm7pjQ@mail.gmail.com>
Subject: [PATCH net v4] cxgb4: fix unbounded ETHTOOL_GRXCLSRLALL walk and NULL deref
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
