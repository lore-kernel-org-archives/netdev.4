Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796251887;
	b=fIosUhVNZxM7nYUtbLHCJMXn+VEeiOc8PvSoRGfLg6zcAyICKUfFmtb7HV5ZnlGUPwUG
	 Gx2k/fWRgY02YqqTzLGq+gZcktfz+eVSUPw8OglptEyfLA4+0IbGWDN2Onux8Cvg6cAwe
	 R2y31mH1gpJwqdJsvKZyDvtBVcF1xd9iKPcypqZFtTLNzA5LTfF4vkqogX1crZffQxZXT
	 ySb6CMR8coBO1gioj42gKPCqX4oYAmEShbAN0lMhOKgw7qJvuhifuZCVpSjt+FO9B0bYH
	 Vbw86a0M0E2b1iPPjhSSgCHaqncxGPdgrL1NCQD5qfSQN6TTNe7Zp+mG5nPZ/qC+bAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796251887;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=bMnPb00pPkefGhCug2KV0KFBrjY2wHL8kuFL5ZmDGeo=;
	b=NRbqo9KQebzW+DxPbr1jmJrPyqknBinzHelhIRAi05UV3BVXriK6uahBBvypWavhYpgT
	 g7I8TKMmBRIb7xPWsuHb7WPXbmx9DQc5tyaq34YNxkikizHroJnHI4utaYPeLGNMnhhL4
	 j2dyRV9bHIpfLSwdDpUV1GPrgQBIuXo2pji69wBlyRQ2qNFulXPoNeFFXMAkxH0pTovGj
	 a5jN2NRwAQdxDjyHk/qjJDYDEOfYlFf+DMUIQDTR4AniqWKOIXX9z7ZL/3IAzRCkhdw6F
	 6UT585nMmBuokUM/tLJenk5T6BLW4p0+Q7ViAHnzv5zqoOSh3QhRKv7H2nj2NkkYrrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=EMs2h8M0;
	arc=none smtp.remote-ip=209.85.216.97
Received: from mail-pj1-f97.google.com (mail-pj1-f97.google.com [209.85.216.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 991D2606A32D
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 22:51:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 991D2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=EMs2h8M0
Received: by mail-pj1-f97.google.com with SMTP id 98e67ed59e1d1-3b09a83d12aso9453582a91.2
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 14:51:26 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796251886; x=1796856686;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=bMnPb00pPkefGhCug2KV0KFBrjY2wHL8kuFL5ZmDGeo=;
        b=KoPFaGi7Rl1SiFOC7jWacDzDcpwaao/AReqkG7nY4JgUcdTBpyJl0R+eOLUA7vuVdY
         wQtcd6zvgHeAzhbxqbR505zM7s4JRlDHGF6CQ7dOZQMIMlLYM8A+euVZEJCFQUKEUCQN
         Iz6fe7F7BqHXKpYawlQkcqYZ2Rj0Pgx19Xb/WTm13fQWv5zzKmicnTZUcj/Ic2/2K6N8
         UBcUAbaxOcwSPm5uARqavfOqvLKLYftCiRPwMb7W2wbEMDEEhCRuoIUGhJuhUbRVHPx4
         n8eGRQeUw8vlmP/LdQQQx00/NAjyg/j18soVuJixR0XpHmiq2myHb3QcJL+vIBEG0UOv
         e1OA==
X-Forwarded-Encrypted: i=1; AL+hErH5Qj4ynghfidw+5C0pSCWmQekmo1DJAjS5KD6VyIG4btiwzSMDrUrQ6bCKzvsjQ5u+YpXHrlI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/wTtdyXlyauHzU0icUCfBqjh3D9bc28QwH+k9XivpV8nYlCmHW
	AEgnA3+Y7HT2jTA6YskeX8YKsGTtgORr402LVECOIqYxoi4GpGYBdpPbaAvJHeRvie0Dy+OAiPD
	PH5u8j3Aaoa2xvy1RMk/otY/YtR2qrwosdlDW0/wXFgxMNDCzGiOc7hoGriI97quqq1CaWS5NW5
	7FtVJZI9GjuurVDb2ganttOV1dv/sHtD3nLw4S/FMK7qH655lGLJSF87AD6VoUDoNlTiXdf8yNQ
	+iSMpIqhELwTAMR
X-Gm-Gg: AZFdTZceSCTI5RbjM8VwxycbS+3WongJbsA934DKgRPP8OtWjXbGeNf4GXPqcglAIJQ
	zOWxtlP2CqSp+Dbr8uoYxaWFZb+twJzkZi5pNEc38vP1/mLLW7kju1rFxyG4b15Z1O/oxzQFMyo
	QLQ0dHM0jznPqgT67dbR3iui8Sln26Nb9HTlPSvXRRRLFCuYQjYFByyNs80G/kkgzSO8ueT4xFe
	qs2W65ytFF8PLVksA141Nu/v5cToKvFNph0ZAbQtwt1h22k+W29XzhUO/PKLWuhkGNVwgUl11gk
	aI/LuSrraN0hD/cpWNbV2lmCRGTmc8WrEbVJL7IXWFgmgh+BXJv69AuSGtUuR8TR/I9iisgzwWf
	37K3oJXJByAT903C7/ETWpo/fLrW+lb+rn8OOBUKAPrFGP5R5qPVIjxhYJDg+rmxahJnxAXuexo
	dHa/e7fbbgcRg29IYEkJC/RfPyCmmlSo+oa/sgY5zQGWU=
X-Received: by 2002:a17:90a:e70c:b0:3ab:4f1:4f7e with SMTP id 98e67ed59e1d1-3b41c92a182mr44261409a91.28.1796251885902;
        Wed, 02 Dec 2026 14:51:25 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-123.dlp.protect.broadcom.com. [144.49.247.123])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b5c7853d63sm546356a91.7.2026.12.02.14.51.24
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 02 Dec 2026 14:51:25 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b40b011aa4so7521781a91.0
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 14:51:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796251883; x=1796856683; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bMnPb00pPkefGhCug2KV0KFBrjY2wHL8kuFL5ZmDGeo=;
        b=EMs2h8M0szD9M2wyRO7Ufnqri4VxCxA9FIO0ru9pHwQE1QDVkIvw6wRl0KdVILbUe4
         CH+qjeorCTuFFFUZ36cxGTCR+8gIOIFVCtE59FDQaFylwPYNUTt6G83DNwR8P76glcw0
         01YH5et1uevTWjXqFmhsDfGVwZY94WHMobVSY=
X-Forwarded-Encrypted: i=1; AL+hErG78ZRsWHEtqH7zxL2RQNoQSbnVXWm57pUgLWakSqFR7KvqinDx4bTmFXl1Tq4jMdrgSjC3t7w=@vger.kernel.org
X-Received: by 2002:a17:90b:1dcd:b0:3b4:bef:9bc7 with SMTP id 98e67ed59e1d1-3b41c7d075fmr44494359a91.7.1796251883145;
        Wed, 02 Dec 2026 14:51:23 -0800 (PST)
X-Received: by 2002:a17:90b:1dcd:b0:3b4:bef:9bc7 with SMTP id 98e67ed59e1d1-3b41c7d075fmr44494337a91.7.1796251882666;
        Wed, 02 Dec 2026 14:51:22 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c784e6d1sm1149305a91.5.2026.12.02.14.51.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 14:51:22 -0800 (PST)
Message-ID: <fe1d9934-d985-4170-b39b-d43f06f6d94b@broadcom.com>
Date: Wed, 2 Dec 2026 14:51:20 -0800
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
Subject: Re: [PATCH net-next v3] net: dsa: b53: mirror CPU-bound frames to
 port 5 when port 8 is unused
To: Joseph Telaak <joseph@telaak.dev>, Jonas Gorski <jonas.gorski@gmail.com>,
 Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean <olteanv@gmail.com>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Florian Fainelli <f.fainelli@gmail.com>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261130-b53-bpdu-mirror-v3-1-3d82c0e0571f@telaak.dev>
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
In-Reply-To: <20261130-b53-bpdu-mirror-v3-1-3d82c0e0571f@telaak.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

On 11/30/26 16:13, Joseph Telaak wrote:
> With port 5 as the CPU port and Broadcom tags, b53_brcm_hdr_setup() puts
> the switch in dual-IMP mode, in which frames for the CPU from the user
> ports still go to port 8: BPDUs, the IGMP/MLD copies
> b53_enable_mcast_snooping() enables, and most traffic of standalone
> ports. On an external switch whose port 8 is not connected these are
> lost, so STP never sees its peers and a loop between two user ports
> takes the host off the network.
> 
> Mirror them to port 5: everything that leaves port 8, and frames to the
> bridge group address as they enter a user port, which the port 8 mirror
> does not deliver from a bridged port. Port 8 is enabled with its link
> forced up, in the disabled STP state and without flood receive, so that
> only frames for the CPU leave it; this relies on port 8 transmitting
> with nothing attached, as it does on the test board. The switch has one
> mirror, so tc mirror offload is refused. Frames to 01:80:c2:00:00:02, 03
> and 0d still do not reach the CPU from a bridged port. The mirror is set
> up only on the 531x5 switches: in a switch inside a SoC, port 8 is wired
> to a SoC MAC, and the external 539x, which has the same mode, is
> untested.
> 
> Observed on a BCM53125 board in real use, with both user ports cabled
> into the same LAN. Tested there with a host sending test frames into a
> user port: bridged, BPDUs, broadcast and flooded multicast reached the
> CPU once each and forwarding kept working; standalone, all but EAPOL to
> 01:80:c2:00:00:03 did, once each. The IGMP/MLD copies were not tested,
> as the test kernel lacks b53_enable_mcast_snooping(). No selftests were
> run.
> 
> Fixes: 8fab459e69ab ("net: dsa: b53: Enable Broadcom tags for 531x5/539x families")
> Fixes: 4227ea91e265 ("net: dsa: b53: prevent standalone from trying to forward to other ports")
> Signed-off-by: Joseph Telaak <joseph@telaak.dev>

Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>

Thanks Joseph!
-- 
Florian
