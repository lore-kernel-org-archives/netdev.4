Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797942916;
	b=g9B9uGNFi/D7WMzieLJ2Vi0SC8YHnDndzJ1CutciRVBG/jlF0PLnvDx/IRKL+fvJX628
	 /cDUTZ68Y2sS1R0zhQ0/OlQDQ/7UfvlS17NlEaQGwUjx9hbe2rgCoxhVvQ309E0+3OnUN
	 H2lmK35OTpoZ9pUKF8/izULD7+39NOkktFmKmi2tg0kIUzpF5b5JDohzUFACSXL14xFPc
	 ue4V4Qgu179x+2HNaozo4aOEFVIRON9idcKZeiSQkVNpau1KLuCb3+OBCdp8RaR78hZza
	 dCqWr+UyF5/vLsXQIhlvLYjPL9rofEB74N/rhc7tYluVrwni4jAkhPvdQtivOUuZaYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942916;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=RBoLVMZDyiB1thOVL9iTxuBuxl1fdAHsNOyCW/6DZnU=;
	b=S5MdrufqGBeMp/vvKExkhUVwicJZJB+vX+2oC5BUup8jGcsoIMJUw1rRvc7j4Rhpz1xV
	 v8N45hYbE5mwgW5nhL09R/BW+dyW4d86IsziifGVpgqGni91rAVP5LwAdJ8QLLpthW6go
	 tBCMJpqEZaK01ikrIq0LSCi7EgxoCr1w/UtSUHmcOk8hNa9glGZClBx5PJchyIrygolJj
	 9LwBC60HfH5737uApUIzOFoJi9mC5zvgmas/YBfpBG1UiZ7RiSro6+ZJvYk+VGZC8wnEv
	 CMzrAMSjnABz0ZTC/ZnAJwnQ1VR2amk7bdwITpyPD+tZ3ldFsw4RuHSYfP4wVCUnNiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=e3G+IUE+;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=X04zVBZq;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2FD3606A693
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 12:35:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2FD3606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=e3G+IUE+;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=X04zVBZq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797942914;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=RBoLVMZDyiB1thOVL9iTxuBuxl1fdAHsNOyCW/6DZnU=;
	b=e3G+IUE+yXsrDfhv5osUncqmDOuKHqV9X6/92NJ5kslscxrqwTKzHfKuwcPCOw3PyiF5eQ
	NY5xQrfenWgCdILytDM64c0LraWyt8h1rpr4Ll6Y2ysMUh83KlVgHslxTFQfFsPJ/S0B1a
	oOXJPfRa0Pd7EQ+2LktH7pPInpJMGQA=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-637-xOnBxXQrPn2Ci4M51TOssw-1; Tue, 22 Dec 2026 12:35:12 +0000
X-MC-Unique: xOnBxXQrPn2Ci4M51TOssw-1
X-Mimecast-MFC-AGG-ID: xOnBxXQrPn2Ci4M51TOssw_1797942911
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4bdb750b41cso6276265e9.2
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 04:35:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797942911; x=1798547711; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RBoLVMZDyiB1thOVL9iTxuBuxl1fdAHsNOyCW/6DZnU=;
        b=X04zVBZqpLJcW3woMYE7QW5PBRiSCLvPi2h7JqtKOTxYQmr7K8OquPJeCxeTPvjkEi
         S6wwOLu5lpWDWYiDAeeS0cQ8Okl+ghddcx6GWiYSHCnDUvB7gN7TtqqI9Fjw0ew1G4OW
         D+c/CY4YtKC4rTGlO65zL7fqK2gelcbWWjTQw9rFFUShxn9amNLhz1/28ZSOPlUWLLrv
         igDZHrNE4KxSOf/GG1a/dkRHFNteZJkP1thEitC/nQ5HL38xvlVHvBwa+sTM2hea+QQ7
         DQ0aoSnB6NYgIwlGAEV1R2DQdAtUOA+25yf4LfmUe1uA+M6xoYLUk3+JARQPfmxPOpJ6
         3a/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797942911; x=1798547711;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RBoLVMZDyiB1thOVL9iTxuBuxl1fdAHsNOyCW/6DZnU=;
        b=skIf/prKYDKfwbR/f4liCABXJbtKcqgi9Q67B+y6XLFDcxvgG/4YJz7x7CbTdQr3GF
         qZk2QkxQRYWVnOUF+l+mEzANbf8/cOIA/pSHGoS+VuARtjTlqqWJ/8xqa2VPTrpOp/0I
         fO31n0ZwysbZMCzLAF9d+ntZn/wYAM9e7J3BjTLv/YgStQGQBiIX/ujRd1CZytOVWD0C
         LWHh9o3fvr9PpcWa/5ggNNq7zM0Qc2u08hWfshjtjUSMU1U5SX8NIJUAVCIY5Upp7HeA
         YvQXdoQ055EcRt/Baw+9660skq/QB6m8B2exAY242xrm33xVbSJas9V4bJI2+aFj8aoM
         QWHg==
X-Forwarded-Encrypted: i=1; AL+hErFpazXrO01vcdRyab2iy+cxg4SPe6j3iCJGco/0vgWoHCTfAKxd2hFCIMPLQI6CVDit34acg8U=@vger.kernel.org
X-Gm-Message-State: AB4q+uH+/96U9tTKj9BGXjzYe/j4mxu1Xo84EyjZeTg6lKhmgMMtnPRb
	8dH7ZiJljtmg10cHM12gyZq/ANUPXcslCzDY7wrG9TOC393a1JMrnW5AiX7Ld10zpHtS+B/NZN3
	NdMfW2qVx6uR3l6DQQyUlIbkcdmQCruV9Gp6pWKLNbk/fcIiV7O9aZQ04jQ==
X-Gm-Gg: AZFdTZc4IfV40FbfJWPwB+g+5TVlSpDHSUWHC3f4rEKCyzCdSOoVkcq+t7SZDZwBmFo
	eNcwrbJB5+zOowUU2OjZEF0z4enJTFyeWawy4xGv3IAPowP3f2eKArQa/rLQSWc442ckPRfR4qO
	rxLPwXOtJkZmZr+u+sz3cyu7CspBci8b7T4+yew+slzwhacJJPXuvtveBBdDo0b/anrkmBhpJGJ
	GL/SEmETP6UKhKf6CGdQ0p9YFmgThhjJsaPIuHK1pxAblyfJIx9tTdHnqTM3ZS9zH9vlgb1BCSG
	fbUzuv5YFDVh7xYfLC1lhlo+lTjzAnMYWjcEunD/OGFJKemJP2Mjgdfig0rimWqnqmZO95SaqJk
	/RxIiRAaxMkt/vILwBfbl0q/NF95hjrLkpHKEr4cxgdBLA+YalXSw3jaA/AbTcPFlJDeGzykO4n
	jl7CYbSVNisJxeqNvLA1XsQeAjkSrvowF8ABsn0U7N
X-Received: by 2002:a05:600c:4f06:b0:4bb:f74e:eafc with SMTP id 5b1f17b1804b1-4bdcf8bed1fmr37101345e9.31.1797942911120;
        Tue, 22 Dec 2026 04:35:11 -0800 (PST)
X-Received: by 2002:a05:600c:4f06:b0:4bb:f74e:eafc with SMTP id 5b1f17b1804b1-4bdcf8bed1fmr37100645e9.31.1797942910637;
        Tue, 22 Dec 2026 04:35:10 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdccbcc642sm70295685e9.0.2026.12.22.04.35.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 04:35:10 -0800 (PST)
Message-ID: <a9f7864f-e035-4997-a404-e82f258f5c6a@redhat.com>
Date: Tue, 22 Dec 2026 13:35:08 +0100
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
Subject: Re: [PATCH net] net: phy: realtek: restore the RTL8211F interrupt
 enable on resume
To: Biju Das <biju.das.jz@bp.renesas.com>, Andrew Lunn <andrew@lunn.ch>
Cc: Willem de Bruijn <willemb@google.com>,
 "netdev-bot+sashiko@kernel.org" <netdev-bot+sashiko@kernel.org>,
 "hkallweit1@gmail.com" <hkallweit1@gmail.com>,
 "linux@armlinux.org.uk" <linux@armlinux.org.uk>,
 "davem@davemloft.net" <davem@davemloft.net>,
 "edumazet@kernel.org" <edumazet@kernel.org>,
 "kuba@kernel.org" <kuba@kernel.org>,
 "shenwei.wang@nxp.com" <shenwei.wang@nxp.com>,
 "f.fainelli@gmail.com" <f.fainelli@gmail.com>,
 "kmehltretter@gmail.com" <kmehltretter@gmail.com>,
 "xiaoning.wang@nxp.com" <xiaoning.wang@nxp.com>,
 "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
 "stable@vger.kernel.org" <stable@vger.kernel.org>, Igor Velkov <iav@iav.lv>
References: <20261213-b4-rtl8211f-iner-v1-1-43b0b9e619ac@iav.lv>
 <179734835269.3136.6403872952382996258@kernel.org>
 <20261215-194226-re-c732d033@iav.lv> <willemb.10497252ac82b@google.com>
 <20261221-010353-re-willem-rtl8211f@iav.lv>
 <5ba57380-ee4e-4b15-86a2-02d687d060a6@lunn.ch>
 <20261221-194200-re-andrew-rtl8211f@iav.lv>
 <TYYPR01MB6603073A9B6F8BFC57EA972E86592@TYYPR01MB6603.jpnprd01.prod.outlook.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <TYYPR01MB6603073A9B6F8BFC57EA972E86592@TYYPR01MB6603.jpnprd01.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/21/26 18:47, Biju Das wrote:
> Hi Andrew,
> 
>> -----Original Message-----
>> From: Igor Velkov <iav@iav.lv>
>> Sent: 21 December 2026 17:43
>> To: Andrew Lunn <andrew@lunn.ch>
>> Cc: Biju Das <biju.das.jz@bp.renesas.com>; Willem de Bruijn <willemb@google.com>; netdev-
>> bot+sashiko@kernel.org; hkallweit1@gmail.com; linux@armlinux.org.uk; davem@davemloft.net;
>> edumazet@kernel.org; kuba@kernel.org; pabeni@redhat.com; shenwei.wang@nxp.com;
>> f.fainelli@gmail.com; kmehltretter@gmail.com; xiaoning.wang@nxp.com; netdev@vger.kernel.org;
>> stable@vger.kernel.org
>> Subject: Re: [PATCH net] net: phy: realtek: restore the RTL8211F interrupt enable on resume
>>
>> On Mon, Dec 21, 2026 at 11:02 +0100, Andrew Lunn wrote:
>>> Please remind us about the whole issue and specifically about mv643xx.
>>
>> It was Biju who asked Marvell, added to Cc. Biju, could you send the reminder?
> 
> As per the analysis,
> 
> " mv643xx does a phy_init_hw(), resetting the PHY, it applies some ethtool settings and then it calls
> phy_start(). Since we are calling phy_init_hw() again during phy_start(),we might be undoing the
> ethtool settings"
FWIW, I would be quite surprised to see any reply from marvel at all.

The per device fix sounds reasonable to me. @Andrew: WDYT?

/P
