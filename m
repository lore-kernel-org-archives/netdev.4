Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796162298;
	b=dRSZtG5HjGzIOhmbTv2xTFhKNmbPtw2wx+9coy0x1wNTaYr8m85AlbpnLqBMLbvuGH5H
	 zEcJ2mM3ZR/mBUuBOAiCK79UuigvQzzpJyThfWmAeWgAVdZbYKvbUhcrinqmVy2igDN7g
	 3h0liXsGt5ZHO210FAIf009pSBiNXPGSRXPzoslmIh2NZnI8ibPdZcaFKsfqQvSlsfX+o
	 kIb7BUYPKPiJUab68Z8WblQnTeD7x13RByCRrgCK+JKlj4mKu4T7t/DhbEvF2KnYYpw1z
	 8lRtulfmMXn7chOHu0IKXEaUbH4mfR6TA44j+Xb1361dA/KA+DybGG5fG8GRS09FeYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796162298;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=V2HJGPfH+UrO87H9bBvc/L01Na0uUFM24x8UQqTzfiI=;
	b=a2lSKJML+GcCArTI8LiJ0R4KP4QBLrSkib47zZ5LvueMnrs+mu7RbYUGlylbMTMkAOlo
	 gmSG5Lozy1k3LBre5s6DCXWcJ70yOW6xQDLuGomLrXvpPlH5OC0xtY+GxtLVNLGTQzKo+
	 NdKVJ4m1/g5J/6/EWyQdpS0br/JzCL9oUufVQ3iKkTY7LViUBYJRZ7WB4IjIS/ne+iPRY
	 4p+XKZWTz5gn+Q72J6WHERlO+UIcAurlvj6sjXgddAieollEwDf6ek7mmckwRFhvmGKbx
	 cpV4NKH6Kf+2ds0Htj+jUGO7xBQURaUMnKd6RNxn87MnCuvk9wLg/9XbVKhX9Nc87tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mbBk5p4k;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AD21606A31A
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 21:58:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AD21606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mbBk5p4k
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-33fb4680717so1968190eec.1
        for <netdev@vger.kernel.org>; Tue, 01 Dec 2026 13:58:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796162297; x=1796767097; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V2HJGPfH+UrO87H9bBvc/L01Na0uUFM24x8UQqTzfiI=;
        b=mbBk5p4k0lvw/hf0oo1mdiJLiqjRNRrqxnitNasNDNFy69Dj2sm+wr41igZ+0bJZ8T
         Edn4zlcdVnjrdAfzP+KPogSp772VJ4bDP8Rcy3Z0GpifExGgZfJerj2qVY9dvq17mhqq
         vdK9k3/8ekiBd/22vJrooTlqAFdt4/czKMuRiJ6CxDRzKc6gMgueREen7RJPAEPTylmv
         X54No/N1z4UvzWE9gcsbF4UaZxxtYq0PpGiPLuGo/LhFLIDZFiK26RrVhgZB7FQCs6i8
         rm+7m9oMrmoFSJ8wGi52oRoXAHPLWpvWmHhAxsoVOqveiozKYKvhWv9UmsQQSuS88Baq
         USCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796162297; x=1796767097;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V2HJGPfH+UrO87H9bBvc/L01Na0uUFM24x8UQqTzfiI=;
        b=YhL3xWn8CTIIHYmuX2uJoZpEveEDf2SvvrNyA3oWU0AXUoZP0AC1jQTbYoJQvYB/PO
         zco/JQUMN1pXxb9+oaZ0YhJUMbmnWOtyOsCVUf2zt3SMVEYHv/fj/4fhMCTCfTjPx5tS
         YXcc6NZoPHi2+2+nLfyopq2xoK9WwwgscHSPQ8r6l38vF/8XiFsxxlZizF3/UE379/tZ
         WfnwhO0QVXJR7U2MswvJA08BLRobJCte7CqiA1bMfqXa3iGy5Y2GYaD8vYKTUzdv/3uA
         xr4wgpmMeypvg3ddFoD4G/CBeOorCogFYY4NP9EZ2oNb3Y8RX8vqHyTFI/wEciwvRXQK
         NiAw==
X-Gm-Message-State: APuU4Z9B57i7vDZRgU6HX9Xhyzf9l9bceLgxbQs53vtEoKogchetXPfQ
	sECGKwmRzIZAbmV3GebLrKxF1GJF4FCweaFtozn3PMOuQLMjMcqcScDg
X-Gm-Gg: AZFdTZfTOW8nb3xAXPdlXjt//zgEuTewjhUBbmToIf6JwN891I/nMWtzqUJOCyLocJm
	JjiwvD29goeOlbeJw2tVPjIKzHQz75JDZvWEaDcEXweiRW9ThqiPPpoYqozs/v4h09r03spnOE2
	51x8JqC4n0PspNDgXfKDCFsgPBPxaQaDwsFQ5cM7KRIOAfHsd3wqsl3TRmPDNluHE++K7fHP7Rk
	BUl9geBR6/zFMvT7lvAs8hSxxuCF931pt0EFhZbKMdkBd97Tnp1EU0CmG7z+QlPzZMUr1F1Coxj
	WfPpWBWlCKdq35nC3Uu3aIbs8vyhYX+ICeWq+KMsI2qHF2P0KClcbVn7UfuUpoV1UZbSXBv3NRO
	3CBtbB4xazYMPs2DRrj3KjygG3ObZJpZO2I0KggVIg7H7R1cY9kgRGcnz8+hCTvhesExCplaz4S
	69B0Xg3zj1VDOFoOGbPCyvr2n7VSesZVduNdbRITC90lrdkiQVQtAgPuu7/IsVb8uWcH+LEtosF
	YnVyC4iVpBrYscGQnDSot4tuUEmbtzu3z4ksKqSqIowUKz8852GFQJ8KdKk58ZNJU351xXb4uHz
	e2aV3WX8JLtaYhbuQr4BR7sTfoE8BiSUi/dXZpIygl740JLm+MxeSIDU
X-Received: by 2002:a05:7301:fe91:b0:386:e392:5031 with SMTP id 5a478bee46e88-386e3925531mr18582434eec.14.1796162297143;
        Tue, 01 Dec 2026 13:58:17 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385c6830815sm101598441eec.20.2026.12.01.13.58.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 13:58:16 -0800 (PST)
Message-ID: <7cb89cb3-e4b0-4a29-9227-6da3c0c21fae@gmail.com>
Date: Tue, 1 Dec 2026 13:58:14 -0800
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
Subject: Re: [PATCH net v4 09/10] net: au1000: keep the MAC stopped until the
 PHY link is ready
To: Simon Horman <horms@kernel.org>, netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 hkallweit1@gmail.com, linux@armlinux.org.uk, shaojijie@huawei.com,
 runyu.xiao@seu.edu.cn, mmyangfl@gmail.com, hvr@gnu.org,
 danny.kukawka@bisect.de, mugunthanvnm@ti.com,
 sebastian.hesselbarth@gmail.com, linux-kernel@vger.kernel.org,
 manuel.lauss@gmail.com
References: <20261121004809.1690280-10-f.fainelli@gmail.com>
 <179557011468.3135.5568658065903608607@kernel.org>
 <20261201102340.GN804035@horms.kernel.org>
Content-Language: en-US, fr-FR
From: Florian Fainelli <f.fainelli@gmail.com>
In-Reply-To: <20261201102340.GN804035@horms.kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/1/26 02:23, Simon Horman wrote:
> On Wed, Nov 25, 2026 at 01:28:34AM +0000, netdev-bot+sashiko@kernel.org wrote:
>> Thank you for your contribution! Sashiko AI review found 3 potential
>> issue(s) to consider.
>>
>> Critical: 0 · High: 1 · Medium: 2 · Low: 0
>>
>> If you believe none of the issues are legitimate, please reply to each
>> issue of Medium severity or higher and explain why the AI is wrong.
>> If any of them are legitimate and you plan to respin, please let patchwork
>> know by including "pw-bot: cr" as a separate line at the end of your reply
>> (one such reply per series is enough).
>>
>> - [High] net: au1000: unattached PHYs on aup->mii_bus lack mac_managed_pm
>> - [Medium] Setting `phydev->mac_managed_pm = true` in au1000_mii_probe()
>>    turns off phylib's MDIO-bus system-sleep handling.
>> - [Medium] When au1000_resume() fails, the interface is left in a state
>>    it cannot leave once it is closed.
> 
> Hi Florian,
> 
> I understand that v4 included some design changes in response to the
> Sashiko review of v3. However, this Sashiko review of v4 does seem to raise
> some correctness questions. I'd appreciate it if you could respond to them.

Certainly, will respond to Sashiko shortly and spin a v5, thanks for 
reviewing the other patches, much appreciated.
-- 
Florian
