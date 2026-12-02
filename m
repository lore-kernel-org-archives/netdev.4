Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796198173;
	b=lofZGAVbDbKag9e9Id2QEWK961gx9d59vNFPXoGRsmaRtmzJZJpQXUWnzXBcuvCDUyR/
	 LD/GDTh/XHhpdPZ5wpdIvLlvua3WDghgDOssYMdo2I66S/Jh1nFWMm3PipuFqEs5OjlvM
	 5ONXJT8zhnuhkqe10n0lUSLHL/uWes9QSSyLtJ5tXWjkx/fPGvBWxdM2xAELOFL9IK3z3
	 JdBD4vOVj79zYrZeJTnipH4bIEaMhGBh5eP3i3gzYJc/kib0BJchqjIvj5qNZZixa4SVT
	 IJnsoyo6BNO1kkoUCTl4Fm53aJN7TivS8B0NUDXWPO0r8RhVOElhlHYRj1INP2hVVNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796198173;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:User-Agent:
	 MIME-Version;
	bh=cldyLLCDCuVBZg8c4wkrbaMacERvXFXkOLXacqCSLu0=;
	b=s9mALUllazbOKphblrR2HMHpub/7KNWWaETRK3DTSrjBOCJjQLfh2QziLgsUDqntPQ1X
	 vk5BpJq7w8MQgrYEdfBdRb/Y3kmhEKPw5H8YLub9bgnKmVtfFve5kRscdfva8UR2IJl4F
	 tDAUNqAHmGDWrYWEywaKK3dDTPttD4IB6VH6S9MOLKS2EwcJUvBLe/pArWI2ieP9uZiuB
	 bSK5+ceEALwqI18QgMy0MgLzhMHkg0UjextkdeOG6zBTV/kqbwjTkAIRvEnKlHMo9oVBl
	 o0ER3eYiJMgmWDgyxqT6DImwSUlxJsDss9LS7RNPFFZ/uJ8DD39VL6u3fGaKvsISFxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=eArT8zt+;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Esszy+C2;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C49ED606A31A
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 07:56:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C49ED606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=eArT8zt+;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Esszy+C2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796198171;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=cldyLLCDCuVBZg8c4wkrbaMacERvXFXkOLXacqCSLu0=;
	b=eArT8zt+Y8DmyoiS2rXdKeFsw9Plr3h+UfXlAiYgreJr4/1k71KegPW8msWmFgX2zNPkRT
	CoRl2dLxHjtwqZ5OODjDHLF5vsf4JlbiPwIz/m0Sd8Y99aF4NOrYVCGNKcOEqP7qDyf9IH
	9hafV9H/2a2QhHdmnaKzEcKgIxkFvmE=
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com
 [209.85.216.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-208-_M0LHiziOISC6dpDOJN9WA-1; Wed, 2 Dec 2026 07:56:09 +0000
X-MC-Unique: _M0LHiziOISC6dpDOJN9WA-1
X-Mimecast-MFC-AGG-ID: _M0LHiziOISC6dpDOJN9WA_1796198169
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b505a2bb1cso6037230a91.2
        for <netdev@vger.kernel.org>; Tue, 01 Dec 2026 23:56:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796198169; x=1796802969; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=cldyLLCDCuVBZg8c4wkrbaMacERvXFXkOLXacqCSLu0=;
        b=Esszy+C2blzP80iRPieGda+WnACO2gLFGTE/pwD3qBZ2mHcSoxXKP71y9B7Sy37jL2
         YHdOPVWL3sBBQZBGQGKGh1TREzWRGHEx96nHCwEWqfBPNP5AOBLKEWHsoqCVL3Gee0tD
         ieRsT8FIANUTbymHyPfXUHiEJdkzRCwDRylvup/HpSreP/ywE3tqHrhHEKKe6q0QwvMu
         yxjjmij3Jzq40WC+zBwg2verJzCepQ0FqewPWCuVvwg7MPb8INWGQ2Ixy6aCZ7vfJCtK
         t2C+IIt7FlFqsg0utPMSibeHjym+ilonLGI+E+rMbBJT5fr+PFHB26mRsAvhVbC7TEVR
         TISg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796198169; x=1796802969;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cldyLLCDCuVBZg8c4wkrbaMacERvXFXkOLXacqCSLu0=;
        b=myt/e2kJNVnnBmAaAohz5inRwLH2XUcpNyEawAfq6w7VtfEE2oB84dqj78BuTWi+qc
         5XwH1RwHlCVioipm40sqybT2y2XgakBdxiX2qahhtzskN9RgX/6PVRVHqUaTRrjsIFut
         h/gQ6rWy5Ak2KIbH7Mndh9nGsTFqzGiboQ2SGa63ewXPKn+9JJiQxXUkVKsVtcCz4EQP
         nMRN+4LtupbSyZQUzVfKvHrp1gdvk2AYBbv7/rNLUh66Yvod0tU52qQNC7SSsTAfNGaE
         yehLN81ryevXBqZ/Cm2MVtakbKbyzTd4pZz+uUlcWyc//PRPZUhYisNemhMAYLpwNfMV
         kM5Q==
X-Forwarded-Encrypted: i=1; AL+hErEz/KMYshMi43mkCzELf1paJdMMVWDF/hlD+2cyg14nZqJz4lMG1q30pKdXLHjercQWxYP5JaQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+OJuLz3LLmaKlwbz/tVyUUI4a02GHoEQR5Xna3qm6or8MTn0f0
	GNZB+DOr2yH9Wwi91lNZjEodWADo+gjW1hug5/8QmlbcvR0epGNtB+2UyOfVueiudoYnZMHnySJ
	AtIMtGV2DIrbDHxWAzjZCPTY8ycqqktG1PRXgwXa6gEYQxCJF727OSTDgyw==
X-Gm-Gg: AZFdTZfYpakWD9crrM/MTxaFsH/Ru6huZmgT5ODfTcn5BVW+L26+Ro8c3daEIJysV7N
	nxOL8z9nAOuleCBQ3ipAzX9Q9wbp/TjwKBUGyNkBqjtjCWnpUbfvdulRBFzgr0atvubpeiJOERl
	hlpUn9PXQsOaS1tUyMgnhr9n8RX3YGzXs17LbhT1Ls986QwlneesReBC2OqzZwlQnoAqNkRoi2z
	OsIVJpP6OvIT9HdhWxFCbDJUCsLdfeOyIvB/6JIqRPH0407NfCqXCRQ0HOEaunuY4viqtk0vohV
	y/yEed5DHKpdWHLyqmxS+tzyMfmVdSXQN/xMD9ODLNSqWwPaHv2y8MSEatG8GEHC8i7TxH4hIdy
	ZzFz/ZybBJ5pT+GFRLjdlbfXtLfRqybqkpfQ27du8U5oI/32cphYb9Dt4lo7uiXW1Y4H/1Z+5eO
	tI
X-Received: by 2002:a17:90b:2c84:b0:3ac:a203:e092 with SMTP id 98e67ed59e1d1-3b41c7b6864mr36688601a91.1.1796198168780;
        Tue, 01 Dec 2026 23:56:08 -0800 (PST)
X-Received: by 2002:a17:90b:2c84:b0:3ac:a203:e092 with SMTP id 98e67ed59e1d1-3b41c7b6864mr36688577a91.1.1796198168305;
        Tue, 01 Dec 2026 23:56:08 -0800 (PST)
Received: from [10.200.69.177] (nat-pool-muc-u.redhat.com. [149.14.88.27])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41adcafe0sm64907426a91.16.2026.12.01.23.55.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 23:56:07 -0800 (PST)
Message-ID: <e5d31405ca60fe76b780159799830131d878935d.camel@redhat.com>
Subject: Re: [PATCH net] net: wwan: t7xx: Do not call pcim_enable_device()
 on every reinit
From: "pstanner@redhat.com" <pstanner@redhat.com>
To: Bjorn Helgaas <helgaas@kernel.org>
Cc: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>, Chandrashekar
 Devegowda	 <chandrashekar.devegowda@intel.com>, Liu Haijun
 <haijun.liu@mediatek.com>,  Ricardo Martinez
 <ricardo.martinez@linux.intel.com>, Loic Poulain
 <loic.poulain@oss.qualcomm.com>, Sergey Ryazanov	 <ryazanov.s.a@gmail.com>,
 Johannes Berg <johannes@sipsolutions.net>, Andrew Lunn
 <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Eric
 Dumazet	 <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo
 Abeni	 <pabeni@redhat.com>, Krzysztof =?UTF-8?Q?Wilczy=C5=84ski?=	
 <kwilczynski@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, 
	netdev@vger.kernel.org
Date: Wed, 02 Dec 2026 08:55:54 +0100
In-Reply-To: <20261201203608.GA477233@bhelgaas>
References: <20261201203608.GA477233@bhelgaas>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Tue, 2026-12-01 at 14:36 -0600, Bjorn Helgaas wrote:
> On Tue, Dec 01, 2026 at 10:45:31AM +0100, pstanner@redhat.com=C2=A0wrote:
> > I think what we can is to document more explicitly what functions you
> > could use when and for what purpose. Especially, we should deprecate
> > pcim_disable_device(), pcim_iounmap() et al.
>=20
> I wonder if sashiko could be taught to look for this issue, e.g.,
> maybe something in
> https://github.com/sashiko-dev/sashiko/blob/main/projects/linux/prompts/m=
aintainers/pci.md?

Can't open that link right now because GitHub shows a "The Unicorns
have taken over" warning  (no joke).

But AFAIK Sashiko already does evaluate documentation and informs users
when they use deprecated functions or use them in places where they
shouldn't?

The cases at hand are legacy cases AFAICS, so the tool couldn't catch
them.

P.
