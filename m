Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798893274;
	b=VRcpsg7lV5BwNti5YeM9SZ1VZnBAad1tO33GwxmKmZp8AjUBAEalTPtkI8Wii11UJhZm
	 qdbAx+O2sJCJXRySZogZ6cJHnPB8tYJ/xF0v/GWeHU6o79lTmYj/V8/3JFclUb0dnRYrw
	 bFW4zn8A24xxFu3oJ7ZRGI37X07s3JO+b5uBMMYchQleDkoCI5M8h/3mPJIZ9LWRZPjaf
	 w4AT1tVa1BHaJh1CAim8uVPaqXzwfwo+GfrzWKUaLlppv/r5z6l+a+jodaLhKSzizJh76
	 /1Y7CKGZd6z1WJoXj58sC35Un9RGyy/P/XSu0AlTKH3gBkQHXhXrm8LkSEOqNLap0pQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798893274;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=Dsi0DJHJiyr6RiiUMtbTThmZ0fSdN8tgES3Fnhq7Iyw=;
	b=d1F+lZ6yArJjxGunI6pLlqbHf9LxKEwuAS6OTJfl7fDaQf8aHQZ7ObqOHMBcQQfQMq6Q
	 5prOuKSmMqRLSFPJzZu5ZMPJNOuXW7AtnfmWCkrYoZqftqB7pR2GHNW9so7RAcKx2ZBS6
	 9KKJhOfgzD67ObH3cN05o5vlXwTaok6uxWqISY6QlqPPWtrlTHTe7Ran/9pnhud5YZ5vm
	 3y6CXFYqIE9quSKJntY1j7cdm+mJTtcHW+93MFVqGVEqyNWZQrl6r1Ny76kTpg8Zjc3kC
	 5K08S2wpNyXUDOTpXZK4Oyw1AH+FDuSssAKXDX6hVUrtkodD0l7iXyuvIfybfOTe6bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Ywzq3QjV;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FEB9606A31F
	for <netdev@vger.kernel.org>; Sat,  2 Jan 2027 12:34:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FEB9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Ywzq3QjV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=Dsi0DJHJiyr6RiiUMtbTThmZ0fSdN8tgES3Fnhq7Iyw=;
	b=Ywzq3QjVSFpZwQ4UVzDWqEgaJrUXaBRirWvhFxcTMvnO8kwzGeHSbePuK+P8KS
	aBl0kEM5gkmHaeM9spx//OuGEpRWG5fGURFHBCGeUcGhZ3yJWe7pLFj0+ovdFltp
	E3i7InfcbwRIAGmARsadUYYAxQoeY8Fw16johLHAIwbRI=
Received: from WIN-TOG0NDEIICD.localdomain (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgCncjeU7jhr071EPg--.4427S2;
	Sat, 02 Jan 2027 20:33:25 +0800 (CST)
From: Shirong Zhao <shxzhaosr@163.com>
To: <netdev-bot+sinfo@kernel.org>
Cc: <anthony.l.nguyen@intel.com>, <przemyslaw.kitszel@intel.com>,
 <jacob.e.keller@intel.com>, <aleksander.lobakin@intel.com>,
 <maciej.fijalkowski@intel.com>, <andrew+netdev@lunn.ch>,
 <davem@davemloft.net>, <edumazet@kernel.org>, <kuba@kernel.org>,
 <pabeni@redhat.com>, <intel-wired-lan@lists.osuosl.org>,
 <netdev@vger.kernel.org>
Subject:
 Re: [PATCH net v2] i40e: validate DDP profile layout and section bounds
Date: Sat, 02 Jan 2027 20:33:24 +0800
Message-ID: <179889320436.16.13337680671642245820@163.com>
In-Reply-To: <179889248548.3287.443892517639325285@kernel.org>
References: <179870920765.26450.771106125160111900@163.com>
 <179889216755.16.4099989161284151507@163.com>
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
X-CM-TRANSID:PigvCgCncjeU7jhr071EPg--.4427S2
X-Coremail-Antispam: 1Uf129KBjvdXoWrtw48Xw17Cr4rXw43ArW5ZFb_yoWfKrX_uw
	1Fgw1qyF1DZwsF93W3AF4YqFWrXayUuFn2yr1qg3sIk34vyF47Ga9Ygr9Iv3WvqrWktF4x
	JwnIqanrXwsFkjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IUbna9DUUUUU==
X-CM-SenderInfo: hvk06xhdrv2qqrwthudrp/xtbC7RXJCGs47pU0zAAA3p

Hi,

Thank you for the automated feedback. Here is the missing information:

- Discovery: Found by a static analysis tool scan. It was not reported by a
  user or by syzbot.

- Runtime trigger: We have not triggered the issue at runtime. Our source
  analysis indicates that a malformed DDP profile can reach out-of-bounds
  reads and writes, but we have not run a KASAN reproducer or loaded a
  malformed package on hardware. v2 also addresses two 32-bit size_t
  overflow findings raised during review.

- Hardware/testing: The change was compile-tested only on x86_64 using an
  allmodconfig-style build with GCC 15.2; i40e_common.o and i40e_ddp.o
  compiled cleanly. It has not been tested on a physical i40e NIC, with real
  DDP firmware, or with a full kernel boot/link. A 32-bit build/runtime test
  was not performed.

These limitations were also recorded in the patch review materials. Please
let me know if further information is needed.

Thanks,
Shirong Zhao

