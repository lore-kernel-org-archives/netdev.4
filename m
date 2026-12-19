Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797642680;
	b=ngayIHYjrVrR1FNXG0YOvxGnukhLZSSFHya1R2HP9iFjv+QSdPDYIy85qYnucP6voFE9
	 XqvgYacWPVKVV11ignYlB5qyCmuQvMt6SJ6J1USUWkZ1ip4VDx8kEbDMbYGLC5f7KZaO8
	 4MIPvGHsTXowp56W1biSdI0dkEL53Hve0qB4g7yEC/LcQJ8mL0bzB3Hhk9Gm+eSk9qJ1Z
	 Kbmr6gt4DpgkSh7oo0Xu3SIxJnobINkj6o7aE78MRfeTM0usilkBpAwzUb/OYXgDY3K12
	 8Qrx80br4xMlrHvTtOwsoh005bd+5wdlZoWY5SKJCmW+Ua1lfW4GziR75599BtC6T0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797642680;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=gmWz2yyyAGEYSECWkHIiX4CAdkHNZ5VjXvp1PgUF2Sg=;
	b=OVY0MvLLLQupB47RHL8li0XoNoYkd2TKPUhwoW3f0kslARk57Ov2fXBh28HH3ALAkhFO
	 3GWdNOdamtHSgMBIGPuxLVGsL9/bXvZwwdcOadjjw2cc8UdgB3c9t1HydysuRhmaulE8R
	 SOZd4CXvvHOKmrnf/27/94XcZO8Lp2L8eZ8DtVVrcF38iIBk5hz0Nob8W4KrqQ6sruQ7w
	 /eGdgC4ACi0zlj566JBGJcJ2IdXsuU4O5a41CNLIzEJvYsc7/3n8l3sC3iR8tCpYYKHNA
	 qaXToKIhQf2tx7MkGl35fw6MZ3Ro5M9AHklPaFVsSM4HoSHKyDp6w+oKr0SxW5KxClQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=MrpbGr2G;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89197606A32D
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 01:11:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89197606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=MrpbGr2G
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797642677;
	bh=uELnhUeMdYGXmq1BWahpp9CR8IVgdPngf/BqBOTdC2k=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=MrpbGr2G9p8IrTu63f2gw2KrsWZfUEh6c6ZMiZQzwT8cQ6AMc+misckCCbFta58Zf
	 /csQKNyc3h8lIRBbyl2uA2YONc62AAV0GQDdUSMDnaMQo8GXukOstImlcukLwCTcf4
	 XoDmQOTGYZ0v1wEdokHMOtWQ7ju5O+a9yLR8DctNsSVkd5tLnKaSIaNE3R9EkJ1K4w
	 2RCpvr7z8TdEAaV6pA+45L6idPozo+/div7MtUqZFDI4TV7PgfDSd80gknyXG71Udw
	 3cVW1c41cUDOD7lAtAzuMvG8JJr3XPYIkGstt3sCV6oFzAbqz5DO2MvwuohpPFwOHX
	 e4Zb1qsTMG0yg==
Received: from [100.64.0.241] (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 4A28217E0E89;
	Sat, 19 Dec 2026 02:11:17 +0100 (CET)
Message-ID: <75b18cfd-57a3-49a9-b72b-cef84bccd298@collabora.com>
Date: Sat, 19 Dec 2026 03:11:16 +0200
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
To: Jakub Kicinski <kuba@kernel.org>
Cc: Andrew Lunn <andrew@lunn.ch>, Christian Marangi <ansuelsmth@gmail.com>,
 Heiner Kallweit <hkallweit1@gmail.com>, Russell King
 <linux@armlinux.org.uk>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 kernel@collabora.com, netdev@vger.kernel.org
References: <20261209-as21xxx-fixes-v2-0-a867366a7806@collabora.com>
 <20261209-as21xxx-fixes-v2-9-a867366a7806@collabora.com>
 <ee2c72ab-41ca-4213-a37b-5e3c069c32ac@lunn.ch>
 <210f5205-6a68-445c-8ea7-5c70629eefcd@collabora.com>
 <20261218160714.1930de3b@kernel.org>
Content-Language: en-US
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
In-Reply-To: <20261218160714.1930de3b@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Jakub,

On 12/19/26 2:07 AM, Jakub Kicinski wrote:
> On Wed, 9 Dec 2026 19:52:39 +0200 Cristian Ciocaltea wrote:
>>>> Fixes: 830877d89edc ("net: phy: Add support for Aeonsemi AS21xxx PHYs")
>>>> Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>  
>>>
>>> We are getting into the territory of net-next. You say this is a
>>> prerequisites for doing autoneg over IPC. So this seems like a new
>>> feature, not a fix.  
>>
>> Doing autoneg over IPC in the following patch was the only approach that was
>> effective.  Regardless, we can move this to net-next.
> 
> I'm trying to quickly wrap up our v7.5 PR so I'm going to apply first 8
> patches now. 

Thanks for picking this up.

> Not immediately obvious to me whether AI bot replies to
> patches 10 and 11 can be ignored and don't have the time to investigate
> myself :(

I will handle the remaining patches as net-next material, including the Sashiko
findings.

Regards,
Cristian
