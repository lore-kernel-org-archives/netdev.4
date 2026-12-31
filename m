Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798710484;
	b=388gRVoF2r0fDPLM6dLZjttbDWFT00vIvtp7ECpCKAjozqBQ/wcQivIpg1IOCUmis+p8
	 pJuFmVvsqhBaZAQwFSFcYOHU650vrpd7dbB6TpBLSXWHYqQMO9UU+bMJipnyOb5GzkjSZ
	 hqWiwch/sMcT8GuisttmQ+lxR6rKMiKUYuBIkpsADsD6lyoFQd8+A2zehGNxId1Pf6agv
	 eVKCXMHUdJUNkrdi4qwsLKZeCF74G11JJ54Y7xDlMBeaG1rSzEs82NGzyAZS3mOQ6Hlr7
	 igONsqobBEaz3TPvPczrz2Y0f6LvzGkwrFBauJoLFuVtQ07LUXoIIjmyxuvDk597NLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798710484;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=bTl+93G+2BoJ0rDjVkF0ycTAx8znS3QXI+HzyjfFtKQ=;
	b=j6xMMKpY49Q/HTtogn4mGdYl/Zyr4xZOhSHSa4jC8+w/ketP0vwDGygaUsANAn+Xs9jH
	 jE9HmdgwWFwFzK8+v0FgisOpcJtPqEyQ4zqUEQnX/Bci1mf8Y8D1ysppX2crkv3gsKYp0
	 bMJQULXz69lMVyYpu7lu8eFgA1vh9rgn1lhsqGvgjOOMvetimvi10IYYhqBn20qnOfbUF
	 mfF/NPBAZaZW3/bFORjik2/XYnzYULtAYw745aNh/9HxPubFcyF+enOhqp0DtMpvLLzvg
	 F554ZqfTGaEJiDdy0zW3Iq38PjvoRYFFx6ckIyq0cQCUHUlZSznb87xecv8uCka+WZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=hnXo1l9S;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A43EB606A31F
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 09:48:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A43EB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=hnXo1l9S
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=bTl+93G+2BoJ0rDjVkF0ycTAx8znS3QXI+HzyjfFtKQ=;
	b=hnXo1l9ScxqkMlFdw1GjXReC90dBey4nrto9C4jA8nW3XarVtj0nAXtW4GP+AX
	emjQU9y6b8JC6TxPIJ55NCAJiOJ9RhQG6uqHD5r2a8u7OuSJKaLCoo/vPCudVfTt
	NQN7y8Q8xEFvJRnCpAbIHajH6WTe7Y8brKR4VBXhZtjuQ=
Received: from WIN-TOG0NDEIICD.localdomain (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wD3fyqiJDZrmxAsSQ--.35428S2;
	Thu, 31 Dec 2026 17:47:15 +0800 (CST)
From: Shirong Zhao <shxzhaosr@163.com>
To: <netdev-bot+sinfo@kernel.org>
Cc: <anthony.l.nguyen@intel.com>, <przemyslaw.kitszel@intel.com>,
 <jacob.e.keller@intel.com>, <aleksander.lobakin@intel.com>,
 <maciej.fijalkowski@intel.com>, <andrew+netdev@lunn.ch>,
 <davem@davemloft.net>, <edumazet@kernel.org>, <kuba@kernel.org>,
 <pabeni@redhat.com>, <intel-wired-lan@lists.osuosl.org>,
 <netdev@vger.kernel.org>
Subject: Re: [PATCH net] i40e: validate DDP profile layout and section bounds
Date: Thu, 31 Dec 2026 17:47:14 +0800
Message-ID: <179871043444.14790.4175871981735923210@163.com>
In-Reply-To: <179870941627.3287.17678814704015524673@kernel.org>
References: <179870941627.3287.17678814704015524673@kernel.org>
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
X-CM-TRANSID:_____wD3fyqiJDZrmxAsSQ--.35428S2
X-Coremail-Antispam: 1Uf129KBjvdXoWrtw48Xw17Cr4rXw43ArW5ZFb_yoW3twbE93
	ZYgwn7AF1DZwsF93W3AF45tFW5JayDWFn2yryqq3sFk34kCF4UGanYgr9Iv3W0qrWktF4x
	JwnIvwsrGw42kjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IUUKZX7UUUUU==
X-CM-SenderInfo: hvk06xhdrv2qqrwthudrp/xtbC7QOZ12s2JKMyegAA3y

Hi,

Thank you for the automated feedback. Here is the missing information:

- Discovery: Found by a static analysis tool scan. It was not reported by a
  user or by syzbot.

- Runtime trigger: We have not triggered the issue at runtime. Our source
  analysis indicates that a malformed DDP profile can reach out-of-bounds
  reads and writes, but we have not run a KASAN reproducer or loaded a
  malformed package on hardware.

- Hardware/testing: The change was compile-tested only on x86_64 using an
  allmodconfig-style build with GCC 15.2; i40e_common.o and i40e_ddp.o
  compiled cleanly. It has not been tested on a physical i40e NIC, with real
  DDP firmware, or with a full kernel boot/link.

These limitations were also recorded in the patch review materials. Please
let us know if further information is needed.

Thanks,
Shirong Zhao

