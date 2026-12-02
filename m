Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796198633;
	b=yI5Vw1d2DRKEm+L3kV5Z++bMbDsWy4dhNq+JSEtsWwBxLg95SIK+m9zNAj1FvkOXhbli
	 SM5lb3MH6KquYe4S+2q5WJekp+o5F0VHuw3JwBr7LH05l3R1FGMexnLpjdhovQ5LFaaYh
	 Qdh5SsVndsfGkWDRVhQVWQTBhycr21qS9TrsnawvL01P1hyOYmQR9T9vBcfWE/0xl1yrp
	 BCcKcxWryds/eoMRj1H1u3p+CyR3hXajeSmkYPYieHCyqEv0XYjZajcPjZqEGJVLwBx7n
	 i9JM7Tywtko8EEuUrjhb74NGQ9zLnx+Gt3f+RQlVQdo9gAX7lCoKTAHK/5tOSs7O+4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796198633;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:Autocrypt:Organization:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=qM1xvpm8F2WOJKCw6G+OUkQSfkMRNMI/KwettYfa9yU=;
	b=wooBo3UZPuYWJ0Qv18XteY8fjFSeypNvWpYCyAjou7fqv6hT7gpoNowcY6TrGFl96JJ6
	 aYVI5ZMGTu5XJm68MGavVqww77YN4w3R5bbCCTVZI28WTWpUN5pWBr9PAtFjRj9On8hT1
	 cpiZNMJhUTrAQCLJIn6D8SskqcqEiYHVG4gd4pG8vIBbgPX816haXGAgvd5j6c9ZI0/g6
	 qQoWn0EYUzA3s/F6jhIQULPtmMnlZYNnh+/12ZUcD+f/JTweo2Kc7HrSL+GS+oRv9cwEm
	 b9IDkJADITgj/YA/q776OWO+qaVkJocqFpBwKAbaQGcl//fbV9qvWJLdcFr3IKKxMew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=openvpn.net;
	spf=pass smtp.mailfrom=openvpn.com;
	dkim=pass header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=gXSqzNko;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6DFE606A322
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 08:03:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6DFE606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=openvpn.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=openvpn.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=gXSqzNko
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-492f0a1b685so9152965f8f.0
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 00:03:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=openvpn.net; s=google; t=1796198631; x=1796803431; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:from:content-language:references:cc:to:subject:user-agent
         :mime-version:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=qM1xvpm8F2WOJKCw6G+OUkQSfkMRNMI/KwettYfa9yU=;
        b=gXSqzNkoOzSsx44l0ybz7i6p6EjBCMppf16XlRPBNdgTBG+CjRZlCl4Lb7Ovagc1rE
         OPGMn6ZCgyqWijlCo/XIJrpcONZ8gh9nLG7Uts2GzAggB/vBxyOX0t6ttSvUtAGolfuH
         j2J4q7SXWd8fvD/sCAt5QDm6iM8Yz8ECD5jmpJCluo5BEiJ6hU6VcKHZ9DrXgTq7c45j
         TuKDP0fF9KYfria4SdGUWfrvF9yjEiZEkck9nbHrfKdM5934DgFKkxSN7oxcrsd7fU7F
         UkVFudMcbBgnC9DQN0Z4+0p/eH14t2jwAbfbwgMv1KqPjkiNxGDbBvKmJmoCbk2QOekY
         uSzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796198631; x=1796803431;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:from:content-language:references:cc:to:subject:user-agent
         :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qM1xvpm8F2WOJKCw6G+OUkQSfkMRNMI/KwettYfa9yU=;
        b=yJH5XR+vkGNx6OAVYQUkk/FApoRhwgZf6wZ6SHT7VKv3yVf4mdSXml9HYEGDVI0Baa
         9zYkGT7W+3RhChu6zu0NvGc4Lc8Axq+FH0TuPK+QUaRl2VcKYRGB5at7x5CYQJi10xNh
         dE4hnHwp+v224cisCUafak0FWquGrtwBXBiq0r3L2o9xjVY7BJeCvbtVC+f3iqK4u40t
         +XkhsNtuJqhCuud+ALOcilzC61YVYp8Fn9ZghU/cBq7yqJbM4aO+tPqE8DaG533jNvdF
         ptjUEoLl9NI514hxME6hDceCFHmi79YXF2J38+syJQYjXwgObmA4vBLaqTe/ZID6CC2j
         T/rQ==
X-Forwarded-Encrypted: i=1; AL+hErECWov4O/czRzj7oK/L/n0hG6+DYrypNawZfiKdOOc7wFM8P5MkHWhHGPj4ZYwSpgmzAqSz45A=@vger.kernel.org
X-Gm-Message-State: APuU4Z9A2GaO/y44+t4Dr5qd7crToIcrnMdsFCMbMItvEYxGFrfTsEsD
	zUl5dUg/7x3R8q9mLPJxtf30y9lAQDCcoFUy7unLGUMXUEZSCroqLuo/Rxhx5q3E+nsIuTv26Uh
	c6HJXMBKTv3yxUUTy4QO+KY+ZhQhgHNRkJjbmjZNQxqRIQgRNt48=
X-Gm-Gg: AZFdTZdpkw5khbWEjJ6Yguvr6YWSRhTSvFmktFF6wRgpzQznV3W/0ec/2qDR+f8NCiF
	Wplh6zITCBJYwD2FalbErQO2JTcofMjs0uxQe0ZLaP3yvVmhCb6hkm5JoPCrhY+DWHID5M6kw0i
	v81V6898w7HKW1me+aMTi0DiCScSg6/7P6lRnXumctY55z+DUXd5h/bBKXfxDXL5JmaZTmqCNA4
	Fyqs0vTaksc9lJb1a0NUoL6zlJgnL8yNLo3hm8SWxXPwATQxLKjY4i0/zIbO6GHOiX80FbvDgR4
	pFpVb9JyRtEmMPr/86nihLnzccOBJnDkH7t84jSv0M0kyi4FX5v72v2sZgWUHTTyt4EwY7XABJ5
	KENSRGEh6t14rmG5k8wFPy6GNIZgoN0sVHk7GWYoZ7+i39l04QQ485xdHdq8DTrQp4mFsBQ+5TF
	dYo+MWR0OhJ4eD/agLcy44N2mGL3oOWvipuubqCsgGwjAhKnT2VBXV/Td57X/PzBLkuyVoUBAWS
	VOU2tx4CQ2GodSoOhIQnnkX79c8vuJ1Nm4GiZzISRoDVI0y7+nHdU+ByCPdEdGWQ2PII5magcH1
	kquYsvt3f5x7W6B03LfO69A1wk/NKPk5NCZmWuasT8Q3/DiuoX1UsZU0Zt6njf/51w==
X-Received: by 2002:a05:6000:4812:b0:4a9:1b17:4f34 with SMTP id ffacd0b85a97d-4abb57f7036mr70527791f8f.50.1796198631170;
        Wed, 02 Dec 2026 00:03:51 -0800 (PST)
Received: from ?IPV6:2001:67c:2fbc:1:eeba:c8ad:75a9:e27d? ([2001:67c:2fbc:1:eeba:c8ad:75a9:e27d])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6bb989e3sm77651598f8f.52.2026.12.02.00.03.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 00:03:50 -0800 (PST)
Message-ID: <17dd8504-fd81-4d8e-bfd8-bdee7039c0b6@openvpn.net>
Date: Wed, 2 Dec 2026 09:03:49 +0100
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
Subject: Re: [PATCH net] ovpn: fix use-after-free in ovpn_peer_release()
To: "Bin Luo (University of Electronic Science and Technology of China)"
 <luob87709@gmail.com>, ralf@mandelbit.com, sd@queasysnail.net
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, horms@kernel.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261202073822.702-1-luob87709@gmail.com>
Content-Language: en-US
From: Antonio Quartulli <antonio@openvpn.net>
Autocrypt: addr=antonio@openvpn.net; keydata=
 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
 ifS0+hzvnPVD9wXa9kdjO+0H
Organization: OpenVPN Inc.
In-Reply-To: <20261202073822.702-1-luob87709@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Bin,

On 02/12/2026 08:38, Bin Luo (University of Electronic Science and 
Technology of China) wrote:
> Fixes: 80747caef33d ("ovpn: introduce the ovpn_peer object")
> Signed-off-by: Bin Luo (University of Electronic Science and Technology of China) <luob87709@gmail.com>

Thanks a lot for your contribution!
However, we already have the following in our queue fixing exactly the 
same issue (+ some extra comment):

https://patchwork.openvpn.net/project/ovpn/patch/79158eb33d6442ca84b03593596407cee8aaec0c.1795703343.git.ralf@mandelbit.com/

Regards,



-- 
Antonio Quartulli
OpenVPN Inc.

