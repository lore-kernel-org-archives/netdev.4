Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796618424;
	b=RAb8srjGTqTM8tNUlQnW64pGemPak/mOyTYT2L7AvUSuZs+y6LFZETRw3Ew5yAfbCcPY
	 xYOQ+/DpY2bf+5MX9cXqMf8hpCmbEZPpFNhWCsolZmxjFhCVbRT03Y+oqDk0vRDi7S7Cg
	 rCScy9ywW6LLblCO4pfLRD5u3pLR/03FMwKnKGC2xschvCu5Oi45CVLtzpXS2lIDN71pl
	 mdVAkGvJj0WXi9Y4HbTBoJh34u2kfxm8w3R+6wtXx1uFYeznfbE32LCzI/cOEt4jh20Bc
	 5wx3u849QrqSM9B9iL1GgA7rOm/x7Whg1ntRdjRb0q539kXdiOBGhQGjxHfMQY1kLNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796618424;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=r+VR4O880Qqb19kgqpWdnQMsIUl2hPTxS4cLUYSkb48=;
	b=Z8WtskN78p8aAIiy2f64463mjqVwqUVDMoQocBSWObX7UZvBSPsylF1T3o36wYBT7M0D
	 k0Yz9Ax9SjrgnfGFrCimpAt3ZmvtpNawn/eog54J0y6R5EeZEuzWX71rzdE5U73w+e8J3
	 lTuQ4P0yKc9RMvWzvMYRmWhj4hX58+BxrGNmGAF86o37vGMItf3ErtzjcafgJ/4+UzlaU
	 SjtMhIJF2ZjlQgEfLUTbeTaRy+y79rzclYCFQfcd/jlp9p8jTsJYLWMaDFYM26msjONH3
	 kCAuwU8BgnEDIRmsw/33FAw29opgODwhDk+8Wi7KGhPgcTv4MNCcGAFDSSPJwAQcnPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=fvclfzMc;
	arc=none smtp.remote-ip=111.22.67.151
Received: from cmccmta8.chinamobile.com (cmccmta8.chinamobile.com [111.22.67.151])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 58195606A31D
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 04:40:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58195606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=fvclfzMc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=fvclfzMc28bEQik4xKT1P1nDBACEdFNsVx9zlZI3Bl5zga8m2uA0oENCPk95x6HLYbeeLeTlQsYRh
	 ryp+eGItfmZC/aVu1UmZ4EmZzFet++1HydaMuFRWW4CVHsOdrRbmnab4fEVI8/2YS8TUVcE1O16Lzr
	 36AZDWEnCXVOQ07I=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app02-12002 (RichMail) with SMTP id 2ee26b1638b6607-f378e;
	Mon, 07 Dec 2026 12:40:22 +0800 (CST)
X-RM-TRANSID:2ee26b1638b6607-f378e
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from debian.localdomain (unknown[39.144.156.219])
	by rmsmtp-syy-appsvr08-12008 (RichMail) with SMTP id 2ee86b1638b4d85-ec92c;
	Mon, 07 Dec 2026 12:40:22 +0800 (CST)
X-RM-TRANSID:2ee86b1638b4d85-ec92c
From: caoping@cmss.chinamobile.com
To: idosch@nvidia.com
Cc: netdev@vger.kernel.org,
	kuba@kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	pabeni@redhat.com,
	andrew+netdev@lunn.ch,
	rahul.priolkar@asu.edu,
	caoping@cmss.chinamobile.com
Subject: Re: [PATCH net] netdevsim: Fix race when toggling psample
Date: Sun,  6 Dec 2026 20:40:20 -0800
Message-ID: <20261207044020.1345879-1-caoping@cmss.chinamobile.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206163029.238173-1-idosch@nvidia.com>
References: <20261206163029.238173-1-idosch@nvidia.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Ido,

sorry, I posted a fix for the same issue shortly after yours without
noticing it on the list first. Yours reached the list first, so please
go with it. I have replied to my own thread asking for mine to be dropped
("netdevsim: serialize psample enable and disable",
<20261207022250.1198354-1-caoping@cmss.chinamobile.com>).

In case it is useful, I measured the leak on two 7.4-rc4 builds that
differ only in drivers/net/netdevsim/psample.c; both carry the same
mutex I am withdrawing, so the numbers show the race and that the
serialization removes it, not one specific implementation. Two threads
pinned to different CPUs wrote "1" to
/sys/kernel/debug/netdevsim/netdevsim1/psample/enable at the same time,
then the knob was written "0" once, and the group refcount was read back
through the psample generic-netlink GET_GROUP dump:

  unfixed kernel: 20 leaked references after 500 rounds, 72 after 2000,
                  never returning to 0
  patched kernel: 0 after 2000 rounds

A second enable() serialized behind the first still returns -EBUSY and a
second disable() returns -EINVAL, on both builds, so the error behaviour
is unchanged. I did not reproduce the KASAN use-after-free myself, my
kernels were built without KASAN; your splat documents that symptom.

I have a short Python reproducer that only uses the psample netlink
dump, no KASAN needed. Happy to post it, or to fold it into the netdevsim
selftest, if you think it would help.

Thanks,
Caoping


