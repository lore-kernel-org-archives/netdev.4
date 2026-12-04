Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388525;
	b=FBENizbr2+px+3jzAdZZWXDhze6cFZCt4fPIwdzeSns6dH6DtJgCqpBKgbO3jMxzyxEk
	 EAnH83MSK/dGVf8vf8pG1AMf7s8P8IwKuot6Z5r+LgRDtlhuyPKYg/Vm8FgEhmrRq9Pxm
	 JCHzT53BLevqC9KsyDvDXCHS6nY0fFNPWwe2qLF0iqjAnyoRmZ6zd5rilLeEBbDGbXDUA
	 aylIKo+FPNjy4JnvXgIij0ThZk1vsyCSSO9Cl4XqjajE/17Wi9dVrNnocLJwCqlEl/CK5
	 GIzq4ozifv568DlJNpCI9qrbrb0GQp/cFQ2M2QZx0NR6Ty9SdT5HCrDHfUUcmxzEiKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388525;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Jsbh7EKOo4RTlC/gN/9vBserzRn0aCLLunPeEHlL7Wo=;
	b=U/ZUUQ0wIrxrbJBL+91ByCIraqBRo7vJxI8HT2ujRxYGL18aznXNvCRjxSe17rqFlbHX
	 LsunUTfrdCWnDruLbVxU3p18IAM96Q5onRPQAtOMUldEtjaFS97TcQMcM9XY2aLTf5CLC
	 mbt/Q2mvU3t7/8OossRfdANNURyWSMW0N9GAgcjEgmO+3tH+Tl/7sOhsFXe2hNvuRXU8t
	 EbKcpaadyrc43bwpR50iLE1eyNyjLv+sfsHwOr7YZa8nHai875vNMkVIqto3JBZotxBZJ
	 GkcMbSlyRSFMRI9VoZH0IeD4BPdxBnXAJotAgGj1TlzDLrIXhb/pK9A1QDV8CsQEJiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jclark.com;
	spf=pass smtp.mailfrom=jclark.com;
	dkim=pass header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=OkykxKPX;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44C8F606A32C
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 12:48:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44C8F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jclark.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jclark.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=OkykxKPX
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-cde84cb8803so383199a12.1
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 04:48:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1796388524; x=1796993324; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Jsbh7EKOo4RTlC/gN/9vBserzRn0aCLLunPeEHlL7Wo=;
        b=OkykxKPX/ngcAF+KW1++SM8jb0x3WWvAMxy9F//hLEk6qqT85+VRqi/tNeD3HTKfDr
         8c15ivd3mPxUyP6SM3I4tyOOnqLIA8FKDtxZNHbiehOQcFeGr01pX6xC9f9xorsTs8qE
         Ll2iLmRQ/F4N4pMQZ0o/XO8tRPYC/1EyB5nBFIhh9IBRu3PcBIz0RT8JG8nnN9kv2kRp
         17NEtLk+WIlFJ6JTc32DXO4tanCoLLNyALxbNHfgmog8r9T4YhN9KQ2iX3c1nwmXRvma
         Uo7lIUfdq+GJ7itncHbtHXtOXC2xFU5zFsG81V2asy2QsvGH+QsviBaQvFA0ScPYSjP0
         Mj7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796388524; x=1796993324;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Jsbh7EKOo4RTlC/gN/9vBserzRn0aCLLunPeEHlL7Wo=;
        b=m3QHqBQcNhyaOpH7EhsNCarKe2FvSwYotOhryqwrRl6uPzmeW5jVXalfVG8jfBnJe1
         fAnJKLgv4aFDhgB4tfV51nY3YTG7IlpMgd3tKK8q0LTFEX5+DwN8X2eRuDo/HUEInxDV
         updrXbXKki0ys2ipQ6e2f4YZHrWjj8/24M5v4XlEKGtufviZjfm3qiurAq6koKaQp0wb
         R3GxelH5qmZrPm0nODavN5O2VqWRBb18IU44eXE31VOAreVKZk8G4w07WsqiluSzl+jV
         x2Voi22AIj+KC1Lk/jLOocXobK8UEyK7LudBXqThXx85L4Lln3Ec+Wr3jHuh3ApLmgu6
         CUGA==
X-Forwarded-Encrypted: i=1; AL+hErFh7c8opsKX2aaqfE1WxWOoeQNlmc4RMScOnKP3foPDlxlnpzODD8/0/n7ficqTrT10JGcqhLc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Fwh3bJQfxS5KamFeVXA05NMmRi39VVdLf76mR7M+uuuR9+Ak+
	rzAWIkVtXIcvOuXTVoElrHxa9jvaIvx/th/Ufy11SKius88WcChq4bmHVMPonAyy+A==
X-Gm-Gg: AZFdTZc5XuWondJeSu+rCNda/1OaTfD40+4UQiPqDq3b6eLEPNGjJE2xVoi3m26xg5T
	pGbjUrSyqIV+OXwZeIfteBWqdr082hxiyug+gZrWGw9SrSdoo/GnZHdzQn0YC1xnarUYfsKLPno
	+YMpYQNDdyWFXN5CfObG65L1RFxwuQhOs992xN2y1HIQHPFeavn+ldTUwmoVa632LdN/TQ7GdEM
	AqYNSqgv+4Z8bUpO2/+eDmDRV3MGuxzb/ucZYTPpK6ZSX1Y44RPOvfwVjE0o7tDhj+yL727BPhE
	IJ6y7iJRvWJNyeCfFM3bTYxzpApnjyjOt+mz9yAehzMe1pHaxHjvCKeUdsdAq4RWClcpF915Jvi
	AvqTmiYtpxUMV1ErjdceCOQm6wnYu1Tf96GUTiyj4Kk5uwdEzODoIdwG07x4fQycS8fTs6r7Mze
	xwucZoH5orCFlufkLgbv6YIGqFupc1vup8dn+JriK/uKZLt5B2JPaN/RTSdrHHLpi6ZP7GhdUPh
	n6+Wcw/tc+VoJRaGhiq8t3Bxq8aNcXRYgZRUlMXZYTDauu6k0HulDICqqXahU8uw5lSb9Q53jVc
	tkbb0fQ+uhNf/qeziJX+zpROMzXz/PKrQNTI1Cw6ZLp2cxljAFC7rW0qVXemWCpSA48D8HyeIdF
	mDpGPbfiID+H0mIPUvvI=
X-Received: by 2002:a05:6a21:178a:b0:3e2:7643:3098 with SMTP id adf61e73a8af0-41562b1536cmr2071526637.67.1796388524334;
        Fri, 04 Dec 2026 04:48:44 -0800 (PST)
Received: from cantal.lan ([58.136.231.126])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1234649eesm1345405a12.4.2026.12.04.04.48.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 04:48:43 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: maxime.chevallier@bootlin.com
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	mcoquelin.stm32@gmail.com,
	alexandre.torgue@foss.st.com,
	richardcochran@gmail.com,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH net-next 2/2] net: stmmac: dwmac-socfpga: route the auxiliary snapshot trigger from the FPGA
Date: Fri,  4 Dec 2026 19:48:37 +0700
Message-ID: <20261204124837.4080821-1-jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <e2b7cae4-92e9-466b-984e-b7331e420e13@bootlin.com>
References: <cover.1796106489.git.jjc@jclark.com> <c0bc9280fa492b03753d6eea686fe387e4373df5.1796106489.git.jjc@jclark.com> <e2b7cae4-92e9-466b-984e-b7331e420e13@bootlin.com>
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

Hi Maxime,

On 12/4/26 13:35, Maxime Chevallier wrote:
> Do you know if this is "gen 10" specific, or just for the AgileX5 series?
>
> Because if it's only agilex5, then you shoud create a .set_phy_mode()
> specific to agileX5 that could call the gen_10 one, then do this pps
> trigger config.

I checked the HPS TRMs for Arria 10, Stratix 10 and Agilex 7, and your
suspicion is correct: this is Agilex 5 only.

I will do a v2 with a .set_phy_mode() specific to Agilex 5.

James
