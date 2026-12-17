Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527652;
	b=vPyAVyugcG7fQF0kruPzOqBZ2h48IRQuHAr355ApWg7O1Fi+DSBwFqwJwDFLRsOeBjQY
	 L5NePWP+608733sLrPdxpodfWiaHaRtPwD+O3WyFuCRUJYTgkEGLhS98PXHXvGb9L9kWC
	 BSRIYrb/0kEM6WOr3tP+HbuyQmqSuIH5VEwCI56ufAOxVYh45ulemKj0AVUHH5jfU8nE7
	 L6tNgGn2duff4mvyPEta/A95n8h/F/ZwnCAujDhCdiyHIke8+UcOxKnELYdRvk7mVvBRH
	 AU3rdL9TvW4N0EMQ8xhvD5OY/WvgUFT7dZadKpOhFqccueDm/h/n4xoYdizsK8OywCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527652;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=OqHPWyRd+xJseiziZ8uWD0X3z+Ls4Evu/M9u89Iht20=;
	b=j35mC0llUJXXZg+tZyRePWv5n2aLrIA6efWHvPiI5de4YkbtZjKo4V06pb3seYkcz8RB
	 BF6Aqdu9dvYOdvB5iJZyuvUTH4JJdBhdtFLXug+gZ6PQx3pnhkH/VUAOnUs2Yzc+Hnv1Q
	 z44UZHlJYDelvjUZBBc5a9sNzYHEaaFP44TriVWpHRlJB7fuUMyRmahpFjY+xMVbVzE7i
	 175jis6zEQjgorBOFVNX3hBEKDooK7xmGsWyFqFLoJK/kbkNzfhnQSqkvx/rgQqSyGMO/
	 XWdmjoqOh+VKwPZzD0Y1e7MUQotoQXVxwrjn5qi4/SZM3DsKJH9BGr9KoEmwR39qqBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ifwiv5vu;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=RVxeZPXG;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24587606A68F
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 17:14:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24587606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ifwiv5vu;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=RVxeZPXG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797527651;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=OqHPWyRd+xJseiziZ8uWD0X3z+Ls4Evu/M9u89Iht20=;
	b=ifwiv5vuLJIqUXNUReDsQP9RdO8NiOaK6wJt4ynItf315FWQXHcv+A19W+Q3SV5c1aOyaA
	ZFF3Rtm6HkGUVAtlvUBNI7DtqMNNtj2CB7uTwnMhjDIyJO8cupZibzLNI6UuQwtkJ2P42W
	pf94/AXqueYNtMksauRB/evTNGFYp3w=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-554-rT3vUKzgMG6Rz5ubL8bXwg-1; Thu, 17 Dec 2026 17:14:09 +0000
X-MC-Unique: rT3vUKzgMG6Rz5ubL8bXwg-1
X-Mimecast-MFC-AGG-ID: rT3vUKzgMG6Rz5ubL8bXwg_1797527648
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4e4e1376c6fso717480f8f.1
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 09:14:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797527648; x=1798132448; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OqHPWyRd+xJseiziZ8uWD0X3z+Ls4Evu/M9u89Iht20=;
        b=RVxeZPXGOrf4WfchGdFc6Mnb1LmnA86msUDcYGiy2ArJqtKCGY5wkLp5THttzjA8kc
         r4gwuOTxiIpVHkYTzT6WkAurzmMcjwu5/OdcsGLWvPOutIr0hv1RDSqgCqAN+iVx4Lps
         KxcNPkMrjqlHGSPluBXqaIcUXh84eWKIoQeXKK5cIQhnXtmD0dV1XETo8q0KCm7Of8BW
         Uyu6w6HCugr7ArOreEDhscpHT6ueREzFxizYkxb+G3Vvo6uAMu4vyg0rgVt5R+001pE+
         ybl1GBbN/eJ4y21L+FBg4DjBcOLH2s5yg4w54kYBZNz/7VljxH2SzS80yzbHcL3aM7QR
         3a+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527648; x=1798132448;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OqHPWyRd+xJseiziZ8uWD0X3z+Ls4Evu/M9u89Iht20=;
        b=H/2pw76LgR/iRk3b7Q2AxJYXojvDiAFhjJzcTqMNsl+SdCRZKDEZvvngQhyfCzm76J
         YDDFi5Zxg0mv9W7Lt+1A/rVUopw1aqB589XrjYCN26qN/erw5ELmNjsPHsI1ue1sKx6u
         c41RwVOTAsp7B14EgtQBtO+GjIvl1EsygN+Uwm835jVvY+AGLE6E11dETdeaoHLtOMV7
         ePXiIdcTQDxPi957yEdEDwrirhITWAn/pXhCd+demsUUrB/bGLTimj0j/nqtijhYDY7D
         EnBPflpxO/eTd00W6VnbDCBzrEE055lsp9X+vxgHx99XTMyWjSUUIuCRoo176lJLWUbX
         zFsQ==
X-Forwarded-Encrypted: i=1; AL+hErEcE0WQp31hdv03nkPKRRMIQXRDgD25rpG9CZ0o0PfjINeIxLzNk93+wDhj3KaQyYIArrtr/SY=@vger.kernel.org
X-Gm-Message-State: AB4q+uH1tHP3rLeFVc0bvUoKtHjP1oOXgHCO0zj+PteOl3h67Bdf2kVe
	rZT696fmq+o9+yB+M8/MiU98A6nRX68em3mL5LHAXVL6Qx8cyJ03duYQsdEexPeI+5LfhvqouRE
	4w8Mh9+y/IdDZvlXvdrzhgBqrvTY64TC4QuMZWPRamcfDVUIoe3RXItty3A==
X-Gm-Gg: AZFdTZfFJJpfTrXAqYCxykRX4OzQEB1GDNEW+UwiWYHmSPhshP0VLMyRHZYkxBNcjug
	5Mxq5veUYeBABWAjRcNrz2SJGiz+SBRMRIbiYRvv8Ctj5VtpYBWzN4QTZViVUgF8ggnMUVYTUdo
	Gn0sHegRl2rZWapw6rzI8KCVDX40kWPta+7Aek1L6kEbbiWiNiSFvbnPzlaHthCAEMG/5qBqEJi
	8kllVy4T+fA53i2cC0BKoOi0LJ/yjbka2QMxDrrDuXAdBBuVn31zNERX/pJnQLCSlu6aampJALO
	+9xjx/RAc0hd5MbjxO0XEy9bjWWOh/Ih5KnBdXupQ5zle3UBeaE1hIQ2WAWbhVGyKjLSzLGmrH1
	4VQdOlLa5kK/33RU7dCrfDwWFu9LjqJ4kYH/zdn2zZCBoIElsrdSHrEpxLFGgG3R/4Y3r0uq8mO
	Q7j8fD9GBmack7V6l3ZYceY4cHilq5iGLKU2NpMvVvJpMcPo/rcbXciCM=
X-Received: by 2002:a05:6000:613:b0:4ec:d913:46ee with SMTP id ffacd0b85a97d-4ecd9134961mr1728613f8f.2.1797527647721;
        Thu, 17 Dec 2026 09:14:07 -0800 (PST)
X-Received: by 2002:a05:6000:613:b0:4ec:d913:46ee with SMTP id ffacd0b85a97d-4ecd9134961mr1728552f8f.2.1797527647184;
        Thu, 17 Dec 2026 09:14:07 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327ac1sm15368712f8f.36.2026.12.17.09.14.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 09:14:06 -0800 (PST)
Message-ID: <63c3b37a-8cc1-4e50-828d-073f7a36d633@redhat.com>
Date: Thu, 17 Dec 2026 18:14:05 +0100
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
Subject: Re: [PATCH net-next v25 00/15] net: dsa: realtek: rtl8365mb: add
 support for RTL8367S-VB
To: Mieczyslaw Nalewaj <namiltd@yahoo.com>, linusw@kernel.org,
 andrew@lunn.ch, olteanv@gmail.com, kuba@kernel.org, davem@davemloft.net,
 edumazet@google.com, linux@armlinux.org.uk, luizluca@gmail.com,
 maxime.chevallier@bootlin.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, alvin.sipraga@analog.com, gusfmora@gmail.com,
 kuncy7@gmail.com, fabianotassotti@gmail.com, gabonpivovich@gmail.com,
 contact@c127.dev, o.rempel@pengutronix.de
References: <9d1c4cee-d768-44a5-8a5e-bdd666391f53.ref@yahoo.com>
 <9d1c4cee-d768-44a5-8a5e-bdd666391f53@yahoo.com>
 <b2e1c364-c5a5-4bc5-aa2f-21b223b5d9fa@redhat.com>
 <388b8c0d-8ae4-47fa-badc-6dabff2048d3@yahoo.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <388b8c0d-8ae4-47fa-badc-6dabff2048d3@yahoo.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/17/26 17:25, Mieczyslaw Nalewaj wrote:
> On 12/14/2026 12:46 PM, Paolo Abeni wrote:
>> On 12/13/26 17:21, Mieczyslaw Nalewaj wrote:
>>> This series adds support for the RTL8367S-VB (chip ID 0x6642) to the
>>> rtl8365mb driver. The chip belongs to a new "family D" that differs from
>>> the existing family C in its VLAN and L2 table layouts, speed/RGMII
>>> configuration, SerDes (SDS13) and untagged PCP handling.
> [...]
> 
>> This grossly violates the netdev policies:
>>
>> https://elixir.bootlin.com/linux/v7.4-rc4/source/Documentation/process/maintainer-netdev.rst#L15
>>
>> Additionally this series is threaded to some lore-unknown message. That in
>> turn has a good chance of breaking the nipa tools.
>>
>> I'm setting this series to 'changes requested'. Do not repost before upcoming
>> merge window completes.
> 
> Even though net-next is not closed yet, I understand that I should wait until the 
 > upcoming merge window completes and net-next reopens before posting v26.
 > Please correct me if I am wrong.

Exactly.

/P
