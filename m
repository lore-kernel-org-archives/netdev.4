Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796838763;
	b=3lJuQvf/c1/iFGE2zcjS2UtNIm/3v34CZzwtz0oY6QJ812knqWv++DndypqamsijT/nm
	 x7I1jxlL4RVjQMLwvfRSn68r4hcL4dH/BdlnjFyFb/LlTsyJscGJLWdmsAowDn7IunjWp
	 55PB6q5AemhBDdI+1ZI/0yTilS5PEWIZYJRoNKqdyD+Rn0XUobZkIMSCF4/f9Uwyj83e+
	 lne0Trbxmh+YKdfqsY3s2omU3d4MQpOZvTZ+wgQu/HC6vvD/S8nyZ0JrnsgrQnzqkz3SL
	 SnWBCx98XT7rp7oDBA1JK2JZR7fFFVmYaEVwcQvDFVwtFQfEi8W5G/h/G18Qfhc/MQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796838763;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=ZgPI9QCR9JlvCbUsSyKc184anb3m+utRnzE627riCAk=;
	b=hWAkb966PmeP90cdHbO9/z7Kv4VJiTVWDA99ufrSNEEedFULscoVsh6uAJEAYd2xj9Fj
	 EpaPid+zdf7QyG7m6TDRJAxfBG++SfBsyAMBNiUDHuCOsLEND2a8TTZL7es7jBRyzoRjN
	 ra7J0xP4akD4UQt3u2VC5iFDbFPkUCemFpzaP5/Z38VEVQt1fks+NkN9qK9Mny0+ghQwv
	 9zPXaPZeLCo2Q+uiObH8nYNI1ZSl9ujBPlsk0RHXK3Tong/xEH4dE9K2QKi9wB++vXIzf
	 jJS1IpgEvgu0eOhQqncquoaUA/46ogr58DMAFDEBxUmb/9mPolkoyZH3olcSL7r2KkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=MfGy4adM;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4A42606A32E
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 17:52:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4A42606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=MfGy4adM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796838760;
	bh=hHyvLMCl32HgueIhmciFWqR0fkm+CeAP4QQaaQsmSEQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=MfGy4adMglL/iHtLVDlGAqP0M1EwVDeVll4bqC4NX0YcBZczu/a6STCqD9OJTAFNz
	 6IkEBYcRNFUg2L1xc536nAYB7X+y1hEYRPVmknsJHOQ5fleESv4a+czzKDTDwEqsXB
	 NtKarBHWd2gx879ub5+Czv6eyvLn4Kb3Hy9zjX8CXDbhlLBJ+QIQHdhSUJd2d43axL
	 Y6T04E9vXn7MayN7GVKCUyON95cwZGPeCQX4wlRXBb63ZxRY7bbQotC8bCMNu1I1Yn
	 nS3xYmsD0KdjUqhp2+nF5Xf5RLM+HSWbwJDLSbeVK5CRYgVVPyVSDutsKeESOKFWNQ
	 kumC91iuob9Kg==
Received: from [100.64.0.241] (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 6B95E17E0620;
	Wed, 09 Dec 2026 18:52:40 +0100 (CET)
Message-ID: <210f5205-6a68-445c-8ea7-5c70629eefcd@collabora.com>
Date: Wed, 9 Dec 2026 19:52:39 +0200
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v2 09/11] net: phy: as21xxx: Restore the LED events
 reset by the firmware
To: Andrew Lunn <andrew@lunn.ch>
Cc: Christian Marangi <ansuelsmth@gmail.com>,
 Heiner Kallweit <hkallweit1@gmail.com>, Russell King
 <linux@armlinux.org.uk>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, kernel@collabora.com, netdev@vger.kernel.org
References: <20261209-as21xxx-fixes-v2-0-a867366a7806@collabora.com>
 <20261209-as21xxx-fixes-v2-9-a867366a7806@collabora.com>
 <ee2c72ab-41ca-4213-a37b-5e3c069c32ac@lunn.ch>
Content-Language: en-US
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
In-Reply-To: <ee2c72ab-41ca-4213-a37b-5e3c069c32ac@lunn.ch>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Andrew,

Thanks again for your quick review.

On 12/9/26 6:06 PM, Andrew Lunn wrote:
> On Wed, Dec 09, 2026 at 05:22:55AM +0200, Cristian Ciocaltea wrote:
>> Passing a new top speed to the firmware over IPC may reset the LED
>> events of AS21xxx to off.
> 
> This firmware is so buggy...
> 
> And they should be fixable bugs. So i do wounder if you are putting
> lots of efforts to work around these issues, and then soon a new
> firmware will come out making the PHY actually work...

Yeah, for some reason, getting proper fixes at the firmware level seems to be
more complicated than expected.

> 
>> Fixes: 830877d89edc ("net: phy: Add support for Aeonsemi AS21xxx PHYs")
>> Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
> 
> We are getting into the territory of net-next. You say this is a
> prerequisites for doing autoneg over IPC. So this seems like a new
> feature, not a fix.

Doing autoneg over IPC in the following patch was the only approach that was
effective.  Regardless, we can move this to net-next.

Cristian
