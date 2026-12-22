Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797959427;
	b=Hds7qHjkYqOUdREUS/kmc98uMR8S+K9nvTuE82GViLKfwzgEGZ7bY7mK3pXaZUgkh+vB
	 EJVKKbFzQEsm+ewZVF749kL0hb3wc94DAICOe7kZrQ0pbqGg0meJuxLC7Exv3lYXZdOSt
	 x3WZjqJbn17hZPuZMNVr1l4mZnzrB5TRjXxuQA45Xm3OPalS98LuIzZJO7e60ir7vBnNh
	 vzHwYWrOWUIkxmJy/knvhV4n6Kk9TLGjZxr9SZDQtcd36Usq/cadRck/Wil65EuzQXS0U
	 AWudxNqFmpo5e5hNFfAdSUq6C+iBq+Mcnmw2wg4AZBUZdmtCcvbCfeVloiCboLpanRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797959427;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=m92tu/Yg1iRo2ciVWFsJ3Q+IW/xZXQlLxk+vBJ1v07M=;
	b=eF84F4MVYp8zVb4/s4Ig5kF+7rD8hXAOElvknXfzjoofJwdGCDZwQrXC8zmkBeLMTlTl
	 Gcl3gBvox/yzkSN0dBJTI3pOivLLYIkQlTnav+KWW1PC+GCpAdB25Zjh+gO1KoxHSwfaX
	 V0o4ySQ/jA5ac4iK99bmjk/TFnVKM+4FcSv2vIhUhwCGQlwnjUx358h/bU3THD2r/MdZn
	 72MfBi/gK1rir6YnxN3HuUIiI4dhdFTSjrnRiUhdnJiEcAGseL9+aPCTNf95RlBzRSnfZ
	 Htj878i/+/lipSklBuJFv8NXkqe2LxbQGjL4rtQCxbFBQSmCvgkDJafVpBLBTaBO1GA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=VstYfk8l;
	arc=none smtp.remote-ip=209.85.210.97
Received: from mail-ot1-f97.google.com (mail-ot1-f97.google.com [209.85.210.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0091606A336
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 17:10:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0091606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=VstYfk8l
Received: by mail-ot1-f97.google.com with SMTP id 46e09a7af769-86658ca4d68so665164a34.3
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 09:10:26 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797959426; x=1798564226;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=m92tu/Yg1iRo2ciVWFsJ3Q+IW/xZXQlLxk+vBJ1v07M=;
        b=ybIk54OjL8fpcbInhW9omlTGOSuosITxnbUvypiaXvzCw9zW4hw34dvJR2tsF05k7t
         fguqX5IIbuJ0wMKJzK0WAtH+DAbpkomADFXTMyE/0JAeb2frwZsa+dc9mKQHpjD5WGD1
         AgULFYye608uU4SalKttm/ZefI2shXSrBe+LJXfAGy6TU1gdinbStc5NoVGsp9GpgzrZ
         OId5AVHoFnGArj+V0GqPZuAxjNbkwOieMG0iwounxeU/7g0u4+uXP5MKkXycXeMOZhKM
         uuMy81AjpTYWtAwcYPlH+D0Ievibx0tdcGa+QqjLcmUbfIFX+RAMl+3xYVB/ZIKn3k78
         mYyg==
X-Forwarded-Encrypted: i=1; AL+hErFtGddnV1fUE0cdEYLWilaernP5GRGmVX5G3EZTCt+KG80R85ENwBa6hZIE8/qtyjVYwQ5aA8Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uEDkYzRJCHxHK1qmBzFgB1a3hfNHfqpCBWDRmhmwdkDOs3H4r6W
	POwDwafeGMe4UtXb9CwVDo8ag7C4b1xZst79wqT87ay+qW/lAb4B3nImRqQOZ4ob9FvM7yVXgJl
	wqV+W9fV318Xu91/qEbkJ/K/6vF6SMZ2tm2RHiVDOx3kVdmJwvCIEk7iGe0/dySTTveRXCMOSGU
	6HPq/7aGK598jY7pOmFL/rWdDtQnuYLPMLk6Sa1NhZGMyVe/X2nZxeAxB8JarsYaYNeaqdNDktA
	iKICRbD9rcqz7Ny
X-Gm-Gg: AZFdTZdCb6KHxZYxQPQUq4cGepbzB0hpKZmPfNoN6djD5uykMQ84p7O1BqlzjirLiBy
	wGzJBtO8L7yCBp/uwpkl/UF9eSLMZlXExS9sdghC4KBESby/T2bkELbWBKwomjXb1eCdBWIzVUi
	CcvpR0u8m6mGHcUWkyHc401QKxaatzWcOvAxesj4Tw+MTEv2GESwDlUiuBgvmmE6tMi02Bkhb0q
	qX4ay0qOous0OudS3gmNL/iwO/7M1FWV8pkchmuGCdoXs25eyU5A6BUMxEaQcLSAxKiqQ+SlDqV
	NMKhAVfuaOqJXIPL5PVS0MylsPGzbUreCJOMn1aSc4P7K1a5pUoBTEG3H8wOop92OshY0O51EFq
	hZoNzkLhtRLqa8VimXwUwjoHUWYOQaqL0cA41z4vp3M53oubfrTfHmJOrCBbwtIUQZT8hG9GHy3
	kKTIcYI4uMaEabitmbcY91z+lSRcNtDG4V/QdrMeBwUOo0wUWp9KnsGw==
X-Received: by 2002:a05:6830:2302:b0:81e:a323:f3bc with SMTP id 46e09a7af769-86684008460mr2145678a34.13.1797959425580;
        Tue, 22 Dec 2026 09:10:25 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id 46e09a7af769-8664d1db96bsm591600a34.15.2026.12.22.09.10.25
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 22 Dec 2026 09:10:25 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8f24b84d7f3so817857b3a.1
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 09:10:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797959424; x=1798564224; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m92tu/Yg1iRo2ciVWFsJ3Q+IW/xZXQlLxk+vBJ1v07M=;
        b=VstYfk8lyZRXi4c38PJml6eb4ZhaZXwJvmZFe61VeUhKRmNJLxT2WyDs6lj2ghT4uT
         32TfuWgOCoBWHrZYZdtNbXhnBIxpvTViyVrFR4iv7m7e4IXavH0yV9ANy2tYW2zlBXe3
         XPpNc5FpJ4FCHmETzNrGWMTeeWZfxxVAvJ3AM=
X-Forwarded-Encrypted: i=1; AL+hErEaQnAhreu8CIPpDtJS1nSWU/6Q9qZp5trSfCCODzYaa5T4JQ0SMSoyOiaIUCZFxQ13PVuTNEw=@vger.kernel.org
X-Received: by 2002:a05:6a00:2e1a:b0:8e1:ee46:aec3 with SMTP id d2e1a72fcca58-8f274da372emr2551523b3a.19.1797959424071;
        Tue, 22 Dec 2026 09:10:24 -0800 (PST)
X-Received: by 2002:a05:6a00:2e1a:b0:8e1:ee46:aec3 with SMTP id d2e1a72fcca58-8f274da372emr2551486b3a.19.1797959423558;
        Tue, 22 Dec 2026 09:10:23 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623a8aasm8614686b3a.19.2026.12.22.09.10.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 09:10:22 -0800 (PST)
Message-ID: <0beb4c83-edf2-4ee6-9ab2-fb5a384b70ed@broadcom.com>
Date: Tue, 22 Dec 2026 09:10:20 -0800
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
Subject: Re: [PATCH net] net: dsa: bcm_sf2: enable assisted learning on the
 CPU port
To: Kordian Chmielewski <kudzo51@gmail.com>, netdev@vger.kernel.org
Cc: Florian Fainelli <f.fainelli@gmail.com>,
 Jonas Gorski <jonas.gorski@gmail.com>, Andrew Lunn <andrew@lunn.ch>,
 Vladimir Oltean <olteanv@gmail.com>, "David S . Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Russell King <linux@armlinux.org.uk>, linux-kernel@vger.kernel.org
References: <20261222124254.362678-1-kudzo51@gmail.com>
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
In-Reply-To: <20261222124254.362678-1-kudzo51@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

On 12/22/26 04:42, Kordian Chmielewski wrote:
> The switch does not learn addresses from the frames that the CPU sends.
> Their Broadcom tag has opcode 1, which names the port to send them out
> of, and such frames bypass the address table.
> 
> So when a station moves from a LAN port to an interface of the same
> bridge that is outside the switch, for the switch it stays behind that
> port, as long as the link of the port stays up. This is what happens to
> a client that roams from an access point behind a LAN port to the Wi-Fi
> of the router itself: the bridge knows where it is now, but frames from
> the LAN do not reach it until the old entry ages out, which takes five
> minutes by default. Commit d5f19486cee7 ("net: dsa: listen for
> SWITCHDEV_{FDB,DEL}_ADD_TO_DEVICE on foreign bridge neighbors")
> describes the same case.
> 
> Let DSA put the addresses that the bridge learns on such interfaces into
> the address table, as static entries towards the CPU port. DSA removes
> such an entry when the bridge sees the station on a LAN port again. This
> also stops the switch from flooding the frames for Wi-Fi clients to all
> LAN ports, which it did because it did not know their addresses.
> 
> Tested on a TP-Link Archer AX6000 v1 (BCM4908) with a station that moves
> from a LAN port to the 2.4 GHz Wi-Fi of the router, with the same MAC
> address, and is then pinged from the LAN port it left. Without this
> patch none of 20 pings was answered, with it all 20 were. With it the
> station also answers all 20 pings from another LAN port, on Wi-Fi as
> well as after it has moved back to the first port. With a TAP interface
> in the bridge in place of the Wi-Fi, and without this patch, the first
> answer came about five minutes after the move.
> 
> Fixes: 12f460f23423 ("net: dsa: bcm_sf2: add HW bridging support")
> Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>

Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>

I will submit a fix for b53 separately, because it's clearly also 
affected, thanks!
-- 
Florian
