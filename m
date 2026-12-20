Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797731577;
	b=Ykh9S1jrC3X2JLy5BRxy73X1WICjltfw+/V8FkvyjlS8aV4yG4spiI5ym2hG9IMGR2T3
	 n/jDrsgHuNalTEQyrjV4SsyvYxC9BfKtsq9ZwzInPRZlEPIqRIK84RCvEMkZTn1AWGytf
	 0/Ed7Au5juDDqtz1QnnRcreDTlVRrsNbUYWdVUvHRZm/AI0Boagw/TAsIxY24KKUKW/8n
	 gljAw/Uygu6Pu0Vi00qppA/sVIGw/oQurHrkO8z/5Yoq2Y7FjS4JKyjrvzx2krV4IMv5b
	 s+/NGZyP2NjMZiDUS156LgQOSVTRSyBwE3mfmxe0RCfZ73/2ncTTgKyHwtz2w6FIhUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797731577;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Xk99OhCSblz9lGEWKfUDAhyGtVO/4Ola4EWWSrbcTqY=;
	b=2qVfZVUBmnd9j2ysX6PmVQxWiduzBCoDPLHAslbaOYCzpJjrM/RvEZABCoNLmMbgRNC3
	 pLc2TyaFbgBgaeUKZAuzL6XhcIn8t75kafwXtunvzBNeHVPSKxhRLeicxW6P4cToqBFUA
	 1Zka3iRyt9D3hqzd5i9RZajd66V/bT+w6+ZTDwARgV3hptgsdTKdjXFv/KhsEUfviUxlk
	 cC65PmtVh43vhH7upKykYpHzIYuJ33+jA8fSvoKh0jUl4roZ1o8TW+wsgSLIX1OWpRiDv
	 0+zMR+qmucR3uPMSbSjgYYGLKGw7IAZjRtsvVF07o9ilwPr/O5bIqMCMiSG7YDjMQyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fdpjX9CK;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBC64606A32F
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 01:52:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBC64606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fdpjX9CK
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8f237ff31d0so765407b3a.3
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 17:52:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797731576; x=1798336376; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Xk99OhCSblz9lGEWKfUDAhyGtVO/4Ola4EWWSrbcTqY=;
        b=fdpjX9CKGScwyXKTNbpMIl3aAH2XMfU7XUGMdzx61y0eCrNwxHPsh//o76Ks+FLrgX
         z61RdsgwNnb9bRYb7Rw/+Tpr9KHwSQIFAud8oWcYX7yxVQ9oAStYufSlctUMs6jFu87E
         5UEsbn4p8po8HsfkcvRhsvsJzYsPmtN0DPYYRzQty0vn/OSmlzK9v17csEFXDuM4s2X4
         XWU3+xK8hycskk49ZWnn4kej9Y9jeHb64I9ALUS3eIQ/CldIvF4iRwGOYFmnzatQ91wD
         sVKG0K1Ro0gvvBJhudQk7+3ZZ0b3/mZG9FHEW2AtHJU49yWmPIIJ3j9twKseR+w88DT6
         HSfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797731576; x=1798336376;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xk99OhCSblz9lGEWKfUDAhyGtVO/4Ola4EWWSrbcTqY=;
        b=JHk/fOeVi83bZMF9l5QZcTNpWK5lOytu5rYtvxNjdp+yAvMGFqAtN7vufp7fo02F3m
         d8sjzV/oMdZ2/PCscXWNuZEqQExKYZNRCqbk0QEyvp2rEjIz2MP0I6QwWYn3gp+rSQ84
         JpABBdLX3t3MFHFr3K6389Hc5W5h0jDMd5ZsyDvWsBOeTUrqQFxGHTVOiM6SSVdZlV/a
         oGMT47I3kE+2WDHcmfq9UmeZ8ZGOuU4UNYFuFg8ncqCFYIxtjMEIO7IfdGsyuWJUy+3C
         ztXgBXXQwfS4oGh2yLf0Q4coAtIRuCSmvB7gUI27xNU5I/ETHcQeBGyQbf9vEcWuh+jX
         JN8A==
X-Gm-Message-State: AB4q+uFakv5tLqlXQQYycNJhBS+f09OU0Q//9JnkHlzqZxw/rS+3sHWC
	wbRK1kMVhnptGMU0WRu7WQHNoDVBF+L41LZPwTgJ6IgRUmHrIuwMkQEgHdoelA==
X-Gm-Gg: AZFdTZewJ+Ucu1+5A2H8TX0CpNk12idjR8jx2hUwWxzfeOJQ1v9cN4952q4oAfGx/xy
	755U9D7RKfWuRAznenrmInhAttzNalayiyac4R7NGGvI/iIXbQj8biaOmCVASMrcRHJ7JymFuIk
	bTzbZb84YseWPhs1V2RBAyF70u9/wh5P1EpM+1LbvziaiOsbu7HOgoMTvFbc57Zw9xF8IYfd7X0
	0osSf2frbVO4fW8MFTyeoIC7DdjsW5lDXKMz1Cl9LbxFxjSEqfno1tgbOcmPfTvN7pz/1C4AJRI
	43Ye+ktHiqOOlz/e5yJsYUUI8FacuKKemojZQBURXw3ZHgszn5RKzOOZCbLTbLGEXik8q1pedfT
	2agJEXS0zqcMfP7gabCDBMH1VWfcIX1KJQxkQoUN/Kl5KAQcttX64EYBGWacN/VjqYq3Ulr/fz3
	Aa0QBUA3vwY0VLspPIJuQq1d1js37S4UXqdmrRDpszeZUhWT6E7prw6CYIR+QQcddQxYX9X3bGY
	yUcx4lYUD9Sq14h5a1NnVH2TfexVSrrZquCiuG9MzttPSY9Qq4Q3tk88Vpqj08leeXYTGarfdwF
	Gbn9D/XX38CLfmnoA+EuzOO7PJLeu1NqhQ3LziBH3VdAT1oy67F4R7OnwVdMRLjg7srKO3H1v6m
	JPvxeOFxWa2Je8klS9Iy/Xag=
X-Received: by 2002:a05:6a00:2e03:b0:8e0:9bf5:186b with SMTP id d2e1a72fcca58-8f246125e1cmr2224356b3a.56.1797731575933;
        Sat, 19 Dec 2026 17:52:55 -0800 (PST)
Received: from d.home.yangfl.dn42 ([2a09:bac5:661e:3050::4d0:31])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626cbb5sm2187698b3a.38.2026.12.19.17.52.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 17:52:55 -0800 (PST)
From: David Yang <mmyangfl@gmail.com>
To: netdev@vger.kernel.org
Cc: David Yang <mmyangfl@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH net-next v11 0/2] net: dsa: motorcomm: Add limited ACL flow statistics support
Date: Sun, 20 Dec 2026 09:52:43 +0800
Message-ID: <20261220015248.537811-1-mmyangfl@gmail.com>
X-Mailer: git-send-email 2.53.0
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

This series uses the yt921x hardware flow counters to implement
.cls_flower_stats(). A counter in packet mode is assigned to skip_sw rules
that cannot drop frames. skip_sw rules whose stats request cannot be met
are rejected, and non-skip_sw rules never get a counter.

v11: 
 - fix stale flag with shared block
v10: https://lore.kernel.org/r/20261216213505.3217962-1-mmyangfl@gmail.com
 - set FLOW_ACTION_HW_STATS_DISABLED when no counter
v9: https://lore.kernel.org/r/20261212231742.1908001-1-mmyangfl@gmail.com
 - fix use-after-free in yt921x_acl_del()
v8: https://lore.kernel.org/r/20261211202402.1381466-1-mmyangfl@gmail.com
 - reuse counter for shared TC blocks
v7: https://lore.kernel.org/r/20261208190947.629582-1-mmyangfl@gmail.com
 - do not assign counter for non-skip_sw rules at all
 - rewording
v6: https://lore.kernel.org/r/20261205053825.3798821-1-mmyangfl@gmail.com
 - fix extack message for double counting case
v5: https://lore.kernel.org/r/20261203175220.3567678-1-mmyangfl@gmail.com
 - warn unsatisfiable stats for non-skip_sw rules via extack
 - emit warnings only after every fallible step
v4: https://lore.kernel.org/r/20261202140644.3402265-1-mmyangfl@gmail.com
 - do not accept DELAYED stats and do not assign counter when DISABLED
v3: https://lore.kernel.org/r/20261130164502.1863422-1-mmyangfl@gmail.com
 - reword commit message
 - fix configuration checks
v2: https://lore.kernel.org/r/20261128031905.1355254-1-mmyangfl@gmail.com
 - do not assign counter for police rules
 - reject explicit delay request
 - update lastused only when the counter changes
v1: https://lore.kernel.org/r/20261126060127.185631-1-mmyangfl@gmail.com

David Yang (2):
  net: dsa: motorcomm: Refactor yt921x_acl_find
  net: dsa: motorcomm: Add limited ACL flow statistics support

 drivers/net/dsa/motorcomm/chip.c |   1 +
 drivers/net/dsa/motorcomm/chip.h |   4 +
 drivers/net/dsa/motorcomm/tc.c   | 222 ++++++++++++++++++++++++++++---
 drivers/net/dsa/motorcomm/tc.h   |  17 ++-
 4 files changed, 227 insertions(+), 17 deletions(-)

-- 
2.53.0

