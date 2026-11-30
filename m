Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796036978;
	b=fu8eYRZEd9ePwOsuWCLh5f+W8MW4xOMJvS3NFs0kAKgiuYyy7OgKd4Ffl7IuEwqgvHQn
	 iFaxESqL4/v3pleZivCTh38tkwNe7dCibN5j9vSfIJ428Tl+woTZ8TYzCM36p2WvMfdc+
	 baiQbImxXwS5qBThTBFZk/ijnw8Wz4LK+/2XuTBXOthzkgtWyNziJYr+wVuRyiR8Gi2Ia
	 IbQUITosmOsEKYcOpaeCJfPBflDnMp6OkQWO5+EO5BGgjXQLIQ4t357LjVhwFB+jnddjJ
	 pmo1m3KEIRnkAlQr4AxHOdFT+mLVn5bXsIzbL6/sZZIZm7nu69Jn03Zq4YXuuP5kg5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796036978;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=SISS8lJYSHfq32GQmdp3oo4VnWuDuqS0EsQECevPC6o=;
	b=rX2a6CUL2HvO9jjVT5QDEN/aMOWqVG7W9s1f/W8/UycAdhhPCQASi56wHIE9nd6ko63a
	 TiQB3Ln18PbHZO2b9JTYa0LZpLlwjnnEpr3ENj3MCYviJrWSsvjgWrNSukEScD0UAJ+VK
	 ukg78DgwYltPNAPR2DrS0VLWOVFYPkmAHhzR8beGLF+x36r9QdDAKh0Ra3pOeeHD6pzeS
	 X6U3Lu3YeD3ECjAMafbBY6b3LrnP7XKBeQ2z4IYE1pK4tY9ilvrxCfoJReUOq1e0aBWYY
	 brvibmni3DPRIy1iLA7Frs8rVvYRNl1GZ9veBSzhV+8hEZdveGJtbgAvI6QwRIn41vQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=YzGOwpsg;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53527606A31C
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 11:09:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53527606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=YzGOwpsg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796036976;
	bh=TaIsdWYN+6qdJtTwQLIp7WKtpN8UCjwv1wW035AAGXE=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=YzGOwpsgLAEdTnV6a4NBgoO66rX1UJ+JnkGkzqlAQrq9EaMFYpqN7nd19Gc/KuBKM
	 JoDlu9M9BSE5EkN4ZC+RzPma0fpbHTtaLQyYHN3Ul0PtRXtFbW+AuMXjW73AeITkA8
	 OqZHPejXeuO/Yd0eN+cVdX72n9h+EiTgGdPiJNqvaena19pMwHxsmUqEr3Rel/Fcap
	 EcZXRF1T79V06bKVIUoemBnYS41Nxyl+U7s8alegfd2wLqjzfp+Ry3MvQZrSivC/Nl
	 cOLEPG02qhzLXJCrXVD6G9s4s6EkHyqBEtJt6Gyo852os4jBkt+s/lt1O55cJEgicO
	 ECJgqQIknTT3A==
Received: from [100.64.0.241] (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 08DEA17E01C2;
	Mon, 30 Nov 2026 12:09:35 +0100 (CET)
Message-ID: <7c0b0e47-15d2-4586-a23e-5182a96c597b@collabora.com>
Date: Mon, 30 Nov 2026 13:09:35 +0200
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
Subject: Re: [PATCH net 07/14] net: phy: as21xxx: Write IPC payload under
 ipc_lock
To: Andrew Lunn <andrew@lunn.ch>
Cc: Christian Marangi <ansuelsmth@gmail.com>,
 Heiner Kallweit <hkallweit1@gmail.com>, Russell King
 <linux@armlinux.org.uk>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, kernel@collabora.com, netdev@vger.kernel.org
References: <20261130-as21xxx-fixes-v1-0-1bd2eae6ccbc@collabora.com>
 <20261130-as21xxx-fixes-v1-7-1bd2eae6ccbc@collabora.com>
 <a606fc71-0c68-4f69-8a43-b6193b16bff8@lunn.ch>
Content-Language: en-US
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
In-Reply-To: <a606fc71-0c68-4f69-8a43-b6193b16bff8@lunn.ch>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/30/26 4:53 AM, Andrew Lunn wrote:
> On Mon, Nov 30, 2026 at 02:55:14AM +0200, Cristian Ciocaltea wrote:
>> aeon_ipc_send_msg() writes the message payload to the shared
>> VEND1_IPC_DATA registers before taking ipc_lock.  Two concurrent
>> senders may interleave, so that one overwrites the payload of the
>> other before the corresponding command is issued.  The firmware would
>> then execute a command with the wrong arguments.
>>
>> Take ipc_lock before writing the payload, so that filling the data
>> registers and issuing the command happen atomically with respect to
>> other IPC users.  The argument checks remain outside the lock.
> 
> How theoretical is this? phylib operations are protected by the phylib
> mutex. That should include LEDs.
> 
> What is outside of phylib is things like hwmon devices. Does this
> driver have any paths which don't take the phydev mutex?
> 
> The patch seems theoretically valid, but does it actually bother
> anybody? If not, net-next.

The driver defines IPC_CMD_TEMP_MON_GET but doesn't use it to support any hwmon
temperature features yet, so I'll move it to net-next.

Thanks,
Cristian
