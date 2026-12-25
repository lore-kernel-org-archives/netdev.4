Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798194755;
	b=DLh0djtoiQp5qZl9syVq6ffl8+tLKyGJzEEJd3uKMUjN7PZDOOpPAEGnk7g+AHo+bUtG
	 tdyOw9Q3UBXl34oQjUjGgQV4uEnFOlslbfrd2jXzUEhC3UN8QU+gYHXWl6pIFeOaF+y7g
	 mjiqcKMV/oZzDZurGptgXDSP8MxjodL19S3SNhYLKZH4aEBaRnzChK9q0WwwNdPyye7b/
	 YRmX71onUSaUxLg9cyJrSN7pcsIZ1B1Mc7qF2OiTetkjTCfocS/oD1yTBkC9eMTM2KbAE
	 O4p9a+qtRDAvE2jRkpMsOkYlfR8s7UchWi749pPwP8fkYCj2Jd9Lev0MZvqyTMDJ9Ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798194755;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=gjn40dVi4BRCyjYRd7wYuZ9Frg+m1TNOMUlL4JEoJ+I=;
	b=d46vL1fflhnQAOSP1LTHrwX6fhy4LsYpMJkZB0Q9xSJB90P56XrnhWc1ZDPZDsKvipWZ
	 cEmiKh5wGPxe6g8nTEIPpHGYw3MeJ/Frc1D4iGmlgiTuArPjiillJm/WaLBWki0Jv/FJ4
	 LN2gH+FD2zhAcqIgMa23+CD37FdiZAceIfpjKSVEHrjhYUvhhBmBavv9dCdH87A/1+gCr
	 DRJUpT3u44ECmYnb163mY+xfBavc1Ok1M7A/KUcHAPNaFTqjYtJBybj1PpcHu0oLFwgRj
	 sG06NWwtQSzuCauSmTJSkYOlwBiLH+dneUp+3N0d9+ZnZLaYCeSoztgulchRJpO4b1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VE+XNRkW;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01387606A324
	for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 10:32:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01387606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VE+XNRkW
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so4880373c88.1
        for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 02:32:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798194754; x=1798799554; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gjn40dVi4BRCyjYRd7wYuZ9Frg+m1TNOMUlL4JEoJ+I=;
        b=VE+XNRkWMQJVMqz42YmXae1LorMPff4bw1GCwaBOGXXg3HApMEkfNv7M6TrL2ymZeR
         0+He/5zF40SSSgr1jUgjdp/S0cNcCA+J1KJdw9mi7RfWfDKjvSR3ZN2WhrYzad5rHMcS
         /6mZhtssWB7v5ZU8lurzcTt1UPAoyH49phq3ef0D1NNTTTHrRU9rNwYmh4QXucfasVbI
         7FYxu6szCVeduSgzr3n/FcP1Oar1Xw3AeOujCyVT9izPTNDIxTMq7SaAGPUwFkm/BiUq
         Ao4iX2ehJXcdoUtQlzBSCyjoGRRG1Tek3yUlzjUPK41O+ltOG/LqIbhBriOLVmakD0F6
         RYlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798194754; x=1798799554;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gjn40dVi4BRCyjYRd7wYuZ9Frg+m1TNOMUlL4JEoJ+I=;
        b=mOWdxZ1ZBj4IqX0upg5YiG9oLcqGsNtehVfwqataQ5lkRQCrruuf/8j4seqUeb1FPJ
         Y/aGpuPXoQyPJ1f/XhItb+ftjdriEzR67twdWybX5ei/XxyNclqNt9W0a+5rG2YNLwN8
         a6gx7kQZxWIVJjqpv+w6n28eDCeLIUKNez8pcbGEQvVKh0bHA8p6O6273qXgSG3WIIOy
         jeFpv/YMXuCfmtjjCZyf+VrY0gZgzXehn1M/jZrjK+NS521na/+YK2x6iBzAmyy26g2h
         WdorANRQcgoLO2Zn0/AsdFCS+X9Efivfe1rSvvrxl8umYG3XjhBOxz1gG+SrgTeRrKnY
         46Ng==
X-Gm-Message-State: AB4q+uG5iKJQt/w6I+ql69I9ODRbGRNUqWSp0wDIc8bJ4cLeF3qE1hoi
	A2VwxTEacwgV0Y39zsleXGqYwu21eqkxGDPR+zmMWjisgNhnex7JB9l9E065z6PrbtI=
X-Gm-Gg: AZFdTZfNu7XyrOBEMPBUbvQAlspDdjkt+VTuksbFcYl7Kk7Fx2+ApsWdyZoRls3AK95
	j14hq60/tso/cJo7A0uvQ/D89DzzKpsxX/+0DfmlRWbmZ6uuiXFzJS2L5qm6W+zjMLNjhmLvo+Y
	1eo54X4YDiQN36fuuORLHOjJLMbnpO9EhIG/SK9gG3aFGkLpMFHIlBb8TQmpu/bnUxA6ImQLf70
	83u47PRilbYloCaQVLKcpa+b4MhPZ5vm++C1QQEdZmoRcAB0sbMgnENV8qAZTF0dpYxHG3aOyxk
	R1dTLWgHL5DSoGcdQTvlW62A1ktPZJVB+Be5Htp1rXR+V3nGGrB2euMbWtBF3hPALWq7YosGVsV
	RtDqqvvxy1gES9WoUcgUvMSp5JVpS7bJ2ClQOElS337hwEHhixtFJji9KNQrpH8TJZ9WoMnM5AH
	JwQB8JvByVvIMcnwEWAN0uJLlVLCH/4xDYkVKyk/tvZ9ckJpIfIqH1IcFLk4NEYUZdKHJEnfmMk
	2QAUl2Yg4eRvlJs/XWBkDboBFwL+Gvz2Ub2K+FkhbJ7oMI6vAJKquwn8Ea5/70+idlvcCFPXthH
	hHeGyZMzjOB0jXgdbvlIzufE1hkL75jc1st+KxVOqIBK8+1BbMyFC1AwUSDVtALo1XVkoGI2ys3
	MBYcfXZkM7d4Zt1yYdbjtaNwGxdKbJ37Rd7T0TA==
X-Received: by 2002:a05:7022:b156:10b0:1b7:75f6:3212 with SMTP id a92af1059eb24-1c9b26d24a6mr9811117c88.4.1798194753952;
        Fri, 25 Dec 2026 02:32:33 -0800 (PST)
Received: from tmptu64w2hb.eml (209-87-93-164.client.dsl.net. [209.87.93.164])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb451f9sm57450515c88.7.2026.12.25.02.32.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 02:32:33 -0800 (PST)
From: Hanyang Zhou <justiceupholdyqm@gmail.com>
To: netdev@vger.kernel.org
Cc: Potnuri Bharat Teja <bharat@chelsio.com>, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Subject:
 [PATCH net v6] cxgb4: fix unbounded ETHTOOL_GRXCLSRLALL walk and NULL deref
Date: Fri, 25 Dec 2026 18:32:28 +0800
Message-ID: <179819474894.24688.7109767202166191650@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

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
v6:
 - resend; no code change.  v5 went through the Gmail API, which
   re-wrapped the text body at 80 columns on delivery, so the diff
   cannot be applied from the copy patchwork received.  This revision
   is submitted over SMTP.  Sorry for the noise.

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

diff --git a/drivers/net/ethernet/chelsio/cxgb4/cxgb4_ethtool.c b/drivers/net/ethernet/chelsio/cxgb4/cxgb4_ethtool.c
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

