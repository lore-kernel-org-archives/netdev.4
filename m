Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796400444;
	b=V7c1/PGntEJbKDPqQboA6cw469LiP98fjB1h8M70WZjDnGH1Z8Do7kMreto87IxbTGP/
	 5kZwUh1fvAtNdTZ0IHmQsIow7m8nKEyoXwVIYraWvV6xKrAfnKGKnBlslAz8bG0d6MQf+
	 bPIDnmsENfGy39vO24L/1RFfLhuS4BS0H4Osa9pBhXYDBmi/3XTdQ/BlSrKodDNthdooU
	 3FOi10SSulI46/XxZxG+ZBOgsF/TFvEVaZsYRelxhV/d8Ekhrd8/UNcsJHfu8D9ON++0M
	 /H8rzp10z7nmEfq++GKRjILeQjZPhIHi5/Ub69bkR16aWi5FMnAIAUqG9LPuH/f63AQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796400444;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=8gYPv9I+AKkCN8yTwrbyVhrkz9GAQhDrd7yUjmICS8Y=;
	b=XjQvHRDqE3/gpnUYuxSR2Uor1J0EC9Y7LyVStFDgD5Lrb3HPr0ubXYsMNzHisDo/xOY0
	 IpKSphQXdH6/5wOEG0ajvYq9ReRhPZjnLhCDUAryGb9i+YikAGktjmOswRJDcsNstECWH
	 paeVxfCs1XywhKcRg5n2afpAi1gQrw3ZrGy31LqNazrU3S1+GxXLugOCvZ+OwruW6eXZJ
	 UKcxLNqU0aAcnUjh9DgPSk3a4bkgV18/F8Mj/ximuVFpAyLKd91TCNg27d5JXUB/xSrWv
	 gajbGrnjaPo2kwm/4JyrvRRSNuC4sJU9svR9w/XimBQlYn7XLLRLsSASIwcACjLVmrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b="Wsh/Enhp";
	arc=none smtp.remote-ip=74.125.82.225
Received: from mail-dy1-f225.google.com (mail-dy1-f225.google.com [74.125.82.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C471606A330
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 16:07:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C471606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Wsh/Enhp
Received: by mail-dy1-f225.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso2552550eec.0
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 08:07:24 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796400443; x=1797005243;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:dkim-signature:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8gYPv9I+AKkCN8yTwrbyVhrkz9GAQhDrd7yUjmICS8Y=;
        b=ltaZ8reEfoeCgw4YsHV4FVmF7drzy31l8m3foRznqqDTVx6yiVa/Ww5KEF8MX063M+
         KCdhtyEFls90jrIhmuEZfTXv/QqzTe+/D6LDOHE0oAGaEvz532OCqdBVazCsFjnYGGfC
         4SRS1h9WHLLx0XHKSSrCwgAO+C53lRTmIFsAwyzLupOXWzz23MaYPMydAiU5C5bDtnhf
         NbdD9HznBp1B+4D8AwwJp9TE2W2ki90syUYAmkWlc4oJbVVFG0GcI54b2EGpAlD0scmx
         58V/YTXxyXswaxvMObNLpSXmOLOgNS2KFoCd9MN8oWBn+MolZM+ey3nfE7soS29B7JL6
         Hgew==
X-Gm-Message-State: AB4q+uEa0Yh6OS2JqFrDkzOXsSnhvKcufLFU9wE7RS6rv5Xo13mO02Ft
	6ijHIOAWtTk2VTisFW21I2qRu0UiXH56yp0qfMn7NYAS31wnSTj6HlRjdy2WqriRaXrTYwtb2pQ
	MIFP4TbH6G8EstBnj6k1v0I1B8uFtz5VmUuyx68oZ8HeBBbyCJiQwGtRM1G0Y8Qvkq+hzzMnlJ5
	fINbzE8ae/vIpbzAHtiJgSIqwglTc4Ofy+cBYMGqQ55eIqRpkMMRvqjW0NYe9ODZNHGQnlAHJ2x
	deFc5MM3uKn
X-Gm-Gg: AZFdTZfd6McPCUKtwvAWpjb3j8QsHT1Kg/2H25shS99rwfmSGumiUl+mWEXRpI7UNte
	zstnmGRJ8wKmX44Co0OS9K4yb1FO/T91ShCrC/4cend9uHhN+GhujvSc+OqPPS7Bgtd5yeWkATx
	sIkkCneceTqStZ24Y6vqmpu5Te9J0XL6GQlMHsNHxUirB5SW6S1xfFY63rFFDmS4hkecZdO5L2z
	1ZfEzZnEzYmfR3UwSiqaRtYq5cGCkR2YsR/XQQfZz37MGRv94t8a4kAY6h4cA9B045xFHP1yOzb
	nGcbCCDSyvvIu9f2wLfjclgYqIi7HdjWd1fBEjiAckKgMXdPDay8GGn/eXVlORfooDvQHsJusgV
	IVhk9h9hOEuCsc4GWJi6pC1G5ybFltCewLM10a8Sr2oB4yL3DsujLx30GeimZKcmjIfj3zqb2+l
	sSkUdJylJJjDkgzalrHUIqIdwHY04hf9uiZg==
X-Received: by 2002:a05:693c:23ca:b0:386:a915:8b97 with SMTP id 5a478bee46e88-387521537c9mr2300674eec.27.1796400442847;
        Fri, 04 Dec 2026 08:07:22 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-28.dlp.protect.broadcom.com. [144.49.247.28])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-3875222dfedsm415986eec.28.2026.12.04.08.07.22
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Fri, 04 Dec 2026 08:07:22 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93cb7f9bb86so202898985a.2
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 08:07:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796400441; x=1797005241; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8gYPv9I+AKkCN8yTwrbyVhrkz9GAQhDrd7yUjmICS8Y=;
        b=Wsh/EnhpoDB3P2J4jwIZvCJmzFifTzcJy0z1MqZGzF+MuwiR852ExIss6qpJa3YOMb
         TqDfSJh+2ZzBQOKqdepaiM/s8EJTbq1ixzkr3d+7Unk0TKWIFWolI/zudxJspQqRtuJ9
         Dv0ilSm0ZWIT9OPuI0mUgCOM6M7fQL9Yj3yjA=
X-Received: by 2002:a05:690e:4007:b0:67d:a4e2:eccd with SMTP id 956f58d0204a3-67f7247cc0amr1426341d50.101.1796400076061;
        Fri, 04 Dec 2026 08:01:16 -0800 (PST)
X-Received: by 2002:a05:690e:4007:b0:67d:a4e2:eccd with SMTP id 956f58d0204a3-67f7247cc0amr1426262d50.101.1796400075384;
        Fri, 04 Dec 2026 08:01:15 -0800 (PST)
Received: from mgmt5.dhcp.broadcom.net ([192.19.222.250])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e05633dfsm25686976d6.11.2026.12.04.08.01.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 08:01:14 -0800 (PST)
From: Siva Reddy Kallam <siva.kallam@broadcom.com>
To: leonro@nvidia.com,
	jgg@nvidia.com,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	andrew+netdev@lunn.ch,
	horms@kernel.org
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	vikas.gupta@broadcom.com,
	ajit.khaparde@broadcom.com,
	dharmender.garg@broadcom.com,
	sachin.holla@broadcom.com,
	Siva Reddy Kallam <siva.kallam@broadcom.com>
Subject: [RDMA v2 00/13] Add BNG_RE control path verbs
Date: Fri,  4 Dec 2026 07:47:52 -0800
Message-ID: <20261204155249.1002019-1-siva.kallam@broadcom.com>
X-Mailer: git-send-email 2.43.5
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

Hi,

This patch series adds control path verbs support for the bng_re
driver, along with the corresponding bnge driver changes it depends
on.

Fast path verbs depend on a specific HW resource configuration in the
bnge driver, and work on that is in progress. We plan to submit fast path
verbs support in a follow-up series once the dependent changes in bnge
are pushed and available in the rdma repo.

The corresponding rdma-core user space library patches will also be
published shortly.

1) bnge: Keep the RoCE MSI-X minimum for the MPC vector
2) bng_re: Add RoCE MPC infrastructure and xid manager
3) bng_re: Add support verbs
4) bng_re: Add ucontext/mmap verbs
5) bng_re: Add GID verbs
6) bng_re: Add PD verbs
7) bng_re: Add MR verbs
8) bng_re: Add CQ control path verbs
9) bng_re: Add SRQ control path verbs
10) bng_re: Add statistics verbs
11) bng_re: Add AH verbs
13) bng_re: Add QP control path verbs
14) bng_re: Register device operations with ib-core
====================================================================
Changes from:
v1->v2:
- Addressed Shasiko review comments
- Removed bnge MPC ring reservation changes from this patch series
  and respective bnge changes sent as a pull request
- Increased bnge RoCE minimum MSI-X for the MPC vector

Thanks,
Siva

Mohammed Faraaz (1):
  RDMA/bng_re: Add AH verbs

Raqib Jones (1):
  RDMA/bng_re: Add MPC, XID management, doorbell infrastructure

Sachin Holla (1):
  RDMA/bng_re: Add GID verbs

Siva Reddy Kallam (4):
  bnge: Keep the RoCE MSI-X minimum for the MPC vector
  RDMA/bng_re: Add ucontext/mmap verbs
  RDMA/bng_re: Add CQ verbs
  RDMA/bng_re: Register with ib-core

Suresh Rupanagudi (3):
  RDMA/bng_re: Add PD verbs
  RDMA/bng_re: Add MR verbs
  RDMA/bng_re: Add SRQ verbs

Usman Ansari (2):
  RDMA/bng_re: Add support verbs
  RDMA/bng_re: Add Stats verbs

Usman S. Ansari (1):
  RDMA/bng_re: Add QP verbs

 drivers/infiniband/hw/bng_re/Makefile         |   16 +-
 drivers/infiniband/hw/bng_re/bng_debugfs.c    |  341 ++
 drivers/infiniband/hw/bng_re/bng_debugfs.h    |    2 +
 drivers/infiniband/hw/bng_re/bng_dev.c        |  342 +-
 drivers/infiniband/hw/bng_re/bng_fp.c         |  310 ++
 drivers/infiniband/hw/bng_re/bng_fp.h         |   14 +
 drivers/infiniband/hw/bng_re/bng_fw.c         |   15 +-
 drivers/infiniband/hw/bng_re/bng_fw.h         |   34 +-
 .../infiniband/hw/bng_re/bng_hw_counters.c    |  296 ++
 .../infiniband/hw/bng_re/bng_hw_counters.h    |   89 +
 drivers/infiniband/hw/bng_re/bng_mpc.c        |  565 +++
 drivers/infiniband/hw/bng_re/bng_re.h         |  276 +-
 .../infiniband/hw/bng_re/bng_re_mpc_roce.c    | 1867 +++++++++
 .../infiniband/hw/bng_re/bng_re_mpc_roce.h    |  161 +
 drivers/infiniband/hw/bng_re/bng_res.c        |  467 ++-
 drivers/infiniband/hw/bng_re/bng_res.h        |  353 +-
 drivers/infiniband/hw/bng_re/bng_roce_hsi.h   |  332 +-
 drivers/infiniband/hw/bng_re/bng_sp.c         | 1942 +++++++++-
 drivers/infiniband/hw/bng_re/bng_sp.h         |  390 +-
 drivers/infiniband/hw/bng_re/bng_verbs.c      | 3351 +++++++++++++++++
 drivers/infiniband/hw/bng_re/bng_verbs.h      |  368 ++
 drivers/infiniband/hw/bng_re/bng_xid.c        |  126 +
 drivers/infiniband/hw/bng_re/bng_xid.h        |   26 +
 .../infiniband/hw/bng_re/bng_xid_allocator.c  |  714 ++++
 drivers/infiniband/hw/bng_re/xid_allocator.h  |  106 +
 .../net/ethernet/broadcom/bnge/bnge_auxr.h    |    2 +-
 .../net/ethernet/broadcom/bnge/bnge_resc.c    |   11 +-
 .../net/ethernet/broadcom/bnge/bnge_resc.h    |    2 +-
 include/uapi/rdma/bng_re-abi.h                |  110 +
 include/uapi/rdma/ib_user_ioctl_verbs.h       |    1 +
 30 files changed, 12520 insertions(+), 109 deletions(-)
 create mode 100644 drivers/infiniband/hw/bng_re/bng_fp.c
 create mode 100644 drivers/infiniband/hw/bng_re/bng_fp.h
 create mode 100644 drivers/infiniband/hw/bng_re/bng_hw_counters.c
 create mode 100644 drivers/infiniband/hw/bng_re/bng_hw_counters.h
 create mode 100644 drivers/infiniband/hw/bng_re/bng_mpc.c
 create mode 100644 drivers/infiniband/hw/bng_re/bng_re_mpc_roce.c
 create mode 100644 drivers/infiniband/hw/bng_re/bng_re_mpc_roce.h
 create mode 100644 drivers/infiniband/hw/bng_re/bng_verbs.c
 create mode 100644 drivers/infiniband/hw/bng_re/bng_verbs.h
 create mode 100644 drivers/infiniband/hw/bng_re/bng_xid.c
 create mode 100644 drivers/infiniband/hw/bng_re/bng_xid.h
 create mode 100644 drivers/infiniband/hw/bng_re/bng_xid_allocator.c
 create mode 100644 drivers/infiniband/hw/bng_re/xid_allocator.h
 create mode 100644 include/uapi/rdma/bng_re-abi.h

-- 
2.43.5

