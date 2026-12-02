Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796239040;
	b=Sc5+bOvJSq3GY4awjmcQn9JgZgn2CvmUKC5+GroSfSl6uUWn3gJawSq9eH/LmTPrX7y8
	 FrptNjzHvNcBeA8007Qfz5JOxxGq97So3vja6JIo++T/B6iX1kAxzpQejwUlfWnnsH1mT
	 VpgI7hpVgitdEYZzUM2zQ7r1EhA5HsPIlfbYLf+YcTjRLci7G93ljgWs4KNwnea6+MAov
	 A+YBKQRwO10b7f2abE8fn2+29xOAC5CVEHRrp2ZNbxIvuQJGTuo5ypPWqmGpb3zcqC5Qj
	 aizzadGV1RxDqkG0woJSk+gJDITfQGSbnoVTwzSEFefifXsDcLnNutfE5gxYDlbNT6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796239040;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=UksOZ/JIhaOIHumtIsjAjuCKHBWl1ZLJAgJNRpDzDUc=;
	b=yTC0ei8tavhX7le2qm+shnz015FGXEoh5GxnLVLK2W5mtHSkZzRlma3gt0vTKAU6tRuG
	 krkJ1hFQGmabasWKmkZGMcuTDl7rRnkDksvBPdve5RGyP6e/BE26n0XsMFB3P3CLPOXEe
	 0kfvypSCZzc+y/Xj1c0pshRaL16+gvi/KnrjnXJifxuCdj4aRw0IfLeCdHoSYYeamRMzF
	 c+yEkwqZ6iKcCJF2tP9a0gquZ742IgbSAINULlKoQwcm/ObCLrVg8df7BJha9D+lxCw8x
	 uBU4hzrOmmyQaL4u5+PDjMpIGVWGGzgiZBxwxa9kRvT2CtUQRo48KA5UTTB+LCl034Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Q8WkrOI1;
	arc=none smtp.remote-ip=209.85.215.226
Received: from mail-pg1-f226.google.com (mail-pg1-f226.google.com [209.85.215.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93AFE606A681
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 19:17:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93AFE606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Q8WkrOI1
Received: by mail-pg1-f226.google.com with SMTP id 41be03b00d2f7-cde1479f76fso7194685a12.0
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 11:17:19 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796239039; x=1796843839;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=UksOZ/JIhaOIHumtIsjAjuCKHBWl1ZLJAgJNRpDzDUc=;
        b=QKFRZa0qSd6nUTVrCtGAE0Um6zZR+WsLtplA1LaZts7Crg45Nahkoc8dPe6jD8FRra
         aEdF0ee9TXezRDBCxiwx89dbeMNMdqYd2NBYRiwzQ7CaP198SEk6OFuuQlLa3PqIhtlD
         F9AbrH0bCnX4cMn4i12s2q1TTsKqt6/wVzeOGR//lLQmZFQjlT68NNpRisVzDXqFlzsR
         uCf4QYR9tljqf2sb4yf+XZn7PlLMvGNwAF7nTF8k9KXm84xRnTCtaa4xvG4SK3NUzh9U
         U7tlwXmesvjkNkz3RUbRX5nBitheQeZzqUF+8pErHW8pmN+TV/eZBIlWnSgOCVfp6uXt
         y9AQ==
X-Forwarded-Encrypted: i=1; AL+hErGBkLxY/94M9pHLzV6ibZNcyUhUOIe7vevQCR70Nj3ofPkuw8mMp0g/9E4EBZvlo8yP5w18yc8=@vger.kernel.org
X-Gm-Message-State: APuU4Z82bgXDv/VOyGD8KyvW4aWMKF3JAzfIj08TSsWfh0iVnKMHw+dd
	eXUH7yA7o9vENiJE7KZH7mb0o3wGLBOC6SIKqAHnXDTvX42VnxlRsxDsuJdequcn0ySixFtrpNx
	XTqf1KltdR/FYkZsQz18xLIkjRL0+cyo9ePKADymqDaAPEqfJR+AZxbZlUmubpkp5tUQGqa47gY
	EgZdB3YzgvzD/HS+opchj/jT1/iBP0R9Y+aDLQG31cb2x3N/EwxBEAyaqP4lT25PQaggTXuodyz
	ehfNkYeGjuDVq8b
X-Gm-Gg: AZFdTZddnMfBz9by7wHz5Ss/UHo/mxqcoJ62al/AL8WKWVNyDPz5DW1diNfCsm1ZZOF
	mEVqPliw0oXEYspoQT6Av+oIe4pz/fY8D9dsMt+yTJn9/rMRl5AYPw0TeUvmohSAZeE99wSOdNv
	vhwo/mCPQe5qC3HxqaHtPUtRMKmcWSiT83K44CEWUIRXW9tTC1TXr1EiL39DphjFAPnFQQ1NKK5
	qMqI5Q+ApfNkbOXmMtsjhEkV+lnvmAWRB51ezJcD6N5PNh8HxauP4DzsJ2N7zn3xBlmUm8HrwmO
	EgnlBQNC97IcpCYxKBDIELPu1RG59oSsEt3HeZdI3l/3lw6NDFk7onxewkgP26fByks1/lxkfj1
	/oerpqv6Hw9aJTIAPbY5WwdRa8eLP77YWw+vzfyCz3RopOUmnYqrFw78Oy2i9mVOzbDM09fBSov
	9B4cIg4NmaEw+Qr8JuokVNFs3x0WzKktzi6bzWCPgwhFw=
X-Received: by 2002:a17:90b:498c:b0:3ab:be66:ddbe with SMTP id 98e67ed59e1d1-3b41c902f3emr40636114a91.28.1796239038772;
        Wed, 02 Dec 2026 11:17:18 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-123.dlp.protect.broadcom.com. [144.49.247.123])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b5c762ab3asm218006a91.1.2026.12.02.11.17.18
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 02 Dec 2026 11:17:18 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55db3f05536so140177161cf.3
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 11:17:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796239037; x=1796843837; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UksOZ/JIhaOIHumtIsjAjuCKHBWl1ZLJAgJNRpDzDUc=;
        b=Q8WkrOI1cjTScgopARjR5HVwlefu6GvwIvExqIgC38cLtHcV+xqJkJnewBIONLSz7u
         4DYGVNQiAbNioH0/+8/ED4JvipzTxsUegp7xXJAAmA9Dc6E/ZlVsExDVhPD/fkAbefE0
         UD7HdVLAfKounpa6c+AWDBuxeDtluEY7IhVP0=
X-Forwarded-Encrypted: i=1; AL+hErFVQpai+JBaeYno+UX+3uGco1v1aVLlEiUgeX13PkKXggyJ852C3DxoeH2BWVN59fMWDKlZfUI=@vger.kernel.org
X-Received: by 2002:a05:622a:8ce:b0:537:8412:e659 with SMTP id d75a77b69052e-55d76aaa5f9mr807768271cf.34.1796239037589;
        Wed, 02 Dec 2026 11:17:17 -0800 (PST)
X-Received: by 2002:a05:622a:8ce:b0:537:8412:e659 with SMTP id d75a77b69052e-55d76aaa5f9mr807767371cf.34.1796239036685;
        Wed, 02 Dec 2026 11:17:16 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55dc8895beesm166619101cf.11.2026.12.02.11.17.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 11:17:16 -0800 (PST)
Message-ID: <f09b62f4-f079-4deb-9d07-8280191db88c@broadcom.com>
Date: Wed, 2 Dec 2026 11:17:14 -0800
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
Subject: Re: [PATCH net 1/2] net: phy: broadcom: fix two-step P2P timestamping
To: James Clark <jjc@jclark.com>, Andrew Lunn <andrew@lunn.ch>,
 Heiner Kallweit <hkallweit1@gmail.com>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Richard Cochran <richardcochran@gmail.com>
Cc: Russell King <linux@armlinux.org.uk>,
 Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>,
 Jonathan Lemon <jonathan.lemon@gmail.com>, netdev@vger.kernel.org
References: <cover.1795772837.git.jjc@jclark.com>
 <5cefa3ba7e356bd2d3fa05cef28e875f4fa6266b.1795772837.git.jjc@jclark.com>
Content-Language: en-US, fr-FR
From: Florian Fainelli <florian.fainelli@broadcom.com>
Autocrypt: addr=florian.fainelli@broadcom.com; keydata=
 xsBNBFPAG8ABCAC3EO02urEwipgbUNJ1r6oI2Vr/+uE389lSEShN2PmL3MVnzhViSAtrYxeT
 M0Txqn1tOWoIc4QUl6Ggqf5KP6FoRkCrgMMTnUAINsINYXK+3OLe7HjP10h2jDRX4Ajs4Ghs
 JrZOBru6rH0YrgAhr6O5gG7NE1jhly+EsOa2MpwOiXO4DE/YKZGuVe6Bh87WqmILs9KvnNrQ
 PcycQnYKTVpqE95d4M824M5cuRB6D1GrYovCsjA9uxo22kPdOoQRAu5gBBn3AdtALFyQj9DQ
 KQuc39/i/Kt6XLZ/RsBc6qLs+p+JnEuPJngTSfWvzGjpx0nkwCMi4yBb+xk7Hki4kEslABEB
 AAHNMEZsb3JpYW4gRmFpbmVsbGkgPGZsb3JpYW4uZmFpbmVsbGlAYnJvYWRjb20uY29tPsLB
 IQQQAQgAywUCZWl41AUJI+Jo+hcKAAG/SMv+fS3xUQWa0NryPuoRGjsA3SAUAAAAAAAWAAFr
 ZXktdXNhZ2UtbWFza0BwZ3AuY29tjDAUgAAAAAAgAAdwcmVmZXJyZWQtZW1haWwtZW5jb2Rp
 bmdAcGdwLmNvbXBncG1pbWUICwkIBwMCAQoFF4AAAAAZGGxkYXA6Ly9rZXlzLmJyb2FkY29t
 Lm5ldAUbAwAAAAMWAgEFHgEAAAAEFQgJChYhBNXZKpfnkVze1+R8aIExtcQpvGagAAoJEIEx
 tcQpvGagWPEH/2l0DNr9QkTwJUxOoP9wgHfmVhqc0ZlDsBFv91I3BbhGKI5UATbipKNqG13Z
 TsBrJHcrnCqnTRS+8n9/myOF0ng2A4YT0EJnayzHugXm+hrkO5O9UEPJ8a+0553VqyoFhHqA
 zjxj8fUu1px5cbb4R9G4UAySqyeLLeqnYLCKb4+GklGSBGsLMYvLmIDNYlkhMdnnzsSUAS61
 WJYW6jjnzMwuKJ0ZHv7xZvSHyhIsFRiYiEs44kiYjbUUMcXor/uLEuTIazGrE3MahuGdjpT2
 IOjoMiTsbMc0yfhHp6G/2E769oDXMVxCCbMVpA+LUtVIQEA+8Zr6mX0Yk4nDS7OiBlvOwE0E
 U8AbwQEIAKxr71oqe+0+MYCc7WafWEcpQHFUwvYLcdBoOnmJPxDwDRpvU5LhqSPvk/yJdh9k
 4xUDQu3rm1qIW2I9Puk5n/Jz/lZsqGw8T13DKyu8eMcvaA/irm9lX9El27DPHy/0qsxmxVmU
 pu9y9S+BmaMb2CM9IuyxMWEl9ruWFS2jAWh/R8CrdnL6+zLk60R7XGzmSJqF09vYNlJ6Bdbs
 MWDXkYWWP5Ub1ZJGNJQ4qT7g8IN0qXxzLQsmz6tbgLMEHYBGx80bBF8AkdThd6SLhreCN7Uh
 IR/5NXGqotAZao2xlDpJLuOMQtoH9WVNuuxQQZHVd8if+yp6yRJ5DAmIUt5CCPcAEQEAAcLB
 gQQYAQIBKwUCU8AbwgUbDAAAAMBdIAQZAQgABgUCU8AbwQAKCRCTYAaomC8PVQ0VCACWk3n+
 obFABEp5Rg6Qvspi9kWXcwCcfZV41OIYWhXMoc57ssjCand5noZi8bKg0bxw4qsg+9cNgZ3P
 N/DFWcNKcAT3Z2/4fTnJqdJS//YcEhlr8uGs+ZWFcqAPbteFCM4dGDRruo69IrHfyyQGx16s
 CcFlrN8vD066RKevFepb/ml7eYEdN5SRALyEdQMKeCSf3mectdoECEqdF/MWpfWIYQ1hEfdm
 C2Kztm+h3Nkt9ZQLqc3wsPJZmbD9T0c9Rphfypgw/SfTf2/CHoYVkKqwUIzI59itl5Lze+R5
 wDByhWHx2Ud2R7SudmT9XK1e0x7W7a5z11Q6vrzuED5nQvkhAAoJEIExtcQpvGagugcIAJd5
 EYe6KM6Y6RvI6TvHp+QgbU5dxvjqSiSvam0Ms3QrLidCtantcGT2Wz/2PlbZqkoJxMQc40rb
 fXa4xQSvJYj0GWpadrDJUvUu3LEsunDCxdWrmbmwGRKqZraV2oG7YEddmDqOe0Xm/NxeSobc
 MIlnaE6V0U8f5zNHB7Y46yJjjYT/Ds1TJo3pvwevDWPvv6rdBeV07D9s43frUS6xYd1uFxHC
 7dZYWJjZmyUf5evr1W1gCgwLXG0PEi9n3qmz1lelQ8lSocmvxBKtMbX/OKhAfuP/iIwnTsww
 95A2SaPiQZA51NywV8OFgsN0ITl2PlZ4Tp9hHERDe6nQCsNI/Us=
In-Reply-To: <5cefa3ba7e356bd2d3fa05cef28e875f4fa6266b.1795772837.git.jjc@jclark.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

On 11/27/26 01:50, James Clark wrote:
> On a Raspberry Pi CM4 and CM5, with two-step P2P, the BCM54210PE PHY
> sends an incorrect Pdelay_Resp: its requestReceiptTimestamp is the time
> the Pdelay_Resp was sent, not the time the Pdelay_Req was received.
> This is because the driver puts every PTP event message in TX mode 3,
> in which the PHY writes the TX timestamp into the message. The peer
> then measures a path delay that is tens of microseconds too large.
> 
> Use mode 0 for Pdelay_Resp, in which the PHY leaves the message
> unchanged and still captures the TX timestamp.
> 
> With this patch, on the CM4, the path delay measured with P2P is the
> same as with E2E.
> 
> Fixes: 39db6be781cd ("net: phy: broadcom: Add PTP support for some Broadcom PHYs.")
> Cc: stable@vger.kernel.org
> Signed-off-by: James Clark <jjc@jclark.com>

Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
-- 
Florian
