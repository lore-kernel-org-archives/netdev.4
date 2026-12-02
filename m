Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796245842;
	b=JwbDgMRocDGKmRBJwWCkwlgFxrAYa8hLSkZ/oELAIa4h4EpRpT9cJuYX5EopSnovvqB4
	 INEwOJLR/u5nFX3XMrmKcLLzn1RCDtho2v6AlYpVBvx7rnmt2QyWTpeDM2ELG6d8XICF0
	 x4m+5/wXv7deu67qlI4qz8RBrE0kW7NBB9fQGCsDkFBpgiaCBzLWNnARr9P419xpgHziD
	 E8h5xVRhzH1O8wpLJxjkhCG2Vzs5wGFx1+tqf098Mokr3K5AVgKKn4fSuwn2po9VvtGQo
	 TwH8n1t6sNDRee9dqK24/HWL2c3kxlb0D3CSBx/aC9euATNlce+NbiF1ZSLAm3yCJ5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796245842;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:Autocrypt:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=sfb35DgoqoM+7EEspowLId05R8JcKilslchg8cZlohA=;
	b=KORN1LE6R+hxxPdCaoqzzx6iDbAlum/X0v6XKLjCI9Ag41jJUA7T4S13Mnxostf1fwpE
	 OmCBHjJ/rfnNisdPOvH+V2KFZXKDP4esJY6w3FyKobHN1zeNg2oIQ0u91Mwp1wS5hHwoZ
	 bQa+9DPrBct8uWt/tyO4dxVwQDa6TJVKPqlT21NVP1X21zoZNLVPJ19vBRSDeIxhOk4U3
	 v8ZfBIxTx3fYLJKb+c051moe8PUasMVvpaLY465IpYwTVUVPtTrhl5fSKZ6i3A7R80NqE
	 6zKNrLmqeZ0U0xLgZzs/1KXphku/5VCS1HZyU+IKWIhbjWXdeLoPVyF4RfLMvU0YNig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=YY2b3eTT;
	arc=none smtp.remote-ip=209.85.215.225
Received: from mail-pg1-f225.google.com (mail-pg1-f225.google.com [209.85.215.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A289C606A322
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 21:10:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A289C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=YY2b3eTT
Received: by mail-pg1-f225.google.com with SMTP id 41be03b00d2f7-cd69954c755so9835306a12.3
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 13:10:41 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796245841; x=1796850641;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=sfb35DgoqoM+7EEspowLId05R8JcKilslchg8cZlohA=;
        b=D2Vy23AMqVVXJvcD6bPHi5mlBiAGLOmEfrtkbS5fY7U/heZo2XKzDG7FsNIGZPjPLb
         r77yHb8MwUC5ylr8qsT/LreS5bUWeFsBAOqmVoj4mxP4griK10B/TaeOeAAgf5ukkK5x
         eV2wVqBt15N9vzYPPWbbdHlGvPfO+x1/IY15INYbcaXPvaNq012MkfQYg5kHwBhU8Bpc
         Tcg10fylVps5PbK1lkdaTqXbegWCIV7THSHZ+RJtwxw+KkUbLHU/fYDpPD7A4/1iuLxy
         fb4hafqT864wQT8pzCP9hbIXNiWYBxuiMXTnB58uchNXk02OKP6jM81Wa9fd9GDBb3M+
         cFHg==
X-Gm-Message-State: APuU4Z83aZf2aHgxNFtFgWYR1jaF8kkzLgbrk8v1ttFrlNgjKCfHKhxc
	Rp/VaMn3NkPHI9Eca8Hd2ZEi8k4u/tkGewv/Ty06VY164JgbZ1NwXG/KBIkbe1G0JcGlBdX5xQs
	JsYKxOqYIkIN9vUC4pSkDHuyqOfdI2iSCWH8WvPWvitIV+teehKis0v6IKcR0GkedK6TWeaBivK
	8Ac/I2LbE1r8lnaq9FhgeHz0iUqRMdiTAXHHIY2+pSi3m70reXUYRIsmPwSOachrxQH9Og6OEsr
	9cHRujbTdCQaGeW
X-Gm-Gg: AZFdTZcF4oX57a9HFzNJAcBFKqbUz6RPcACP5OVYLDSVgWlSje+UdNb2qMqpgi6/2mQ
	rBvjcv6Akjs+hk3zv9B01g6pGENWL5ltK+K0hiMy4ym0t5XerZnpRtODUUxpUAzH5iBvj9lXyml
	t+1vveegZ3RMcnRFw3uSlnYHnhj0CgoN76pk4ZOkLxJmdtIKGUra0qMgnjZPXL/p/eODh7soPVV
	ikWATU9WuqYWm+GMaH/a1GFzB6wKmvyy5OE1WpLos9RbbgvNo0E24JIbjaZ+f2uDUP1z/dMBXSE
	JbC59RCTNi29XlxKOGd4uo/oH2MnlcmOjXqphAQqJO8irG3LQPf8QTHLIA/ox+ysxzcJ4BQpvqa
	VZMCIk8lv9CIa7m0Q0fsR+Oa0ycSmOckGZppotZVsh5UH36uZJyiSMVU6+S1J6vYlI0MeHIw7f1
	w2knuy4qF8cYwsA+N7B73nDtJCK2QmzkuSbF0gRZzJXYU=
X-Received: by 2002:a17:90b:1801:b0:3ac:8446:c1b5 with SMTP id 98e67ed59e1d1-3b41c9e4b0dmr42985908a91.31.1796245840655;
        Wed, 02 Dec 2026 13:10:40 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-100.dlp.protect.broadcom.com. [144.49.247.100])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b5c76397f7sm378251a91.3.2026.12.02.13.10.40
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 02 Dec 2026 13:10:40 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-921d32919a3so4029526d6.2
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 13:10:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796245839; x=1796850639; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sfb35DgoqoM+7EEspowLId05R8JcKilslchg8cZlohA=;
        b=YY2b3eTTwqo9ah5RFgRrgyQbgerS1owof00Kuvazs5VW+ZiS3PV3ywoMO5EFHetgBn
         walT80dLDKm3OV2mdzwU+Np7xOfZYoTqcPXfq9cWRtkLFmoqIl30SyPrwbVJRca/FxOX
         4rG+Kk13qNqD/kYqk5nqwOs4NL+DkfvIbdMT4=
X-Received: by 2002:a05:620a:1d05:b0:949:744e:12f2 with SMTP id af79cd13be357-949ba99cd87mr8117795085a.22.1796245839108;
        Wed, 02 Dec 2026 13:10:39 -0800 (PST)
X-Received: by 2002:a05:620a:1d05:b0:949:744e:12f2 with SMTP id af79cd13be357-949ba99cd87mr8117790285a.22.1796245838698;
        Wed, 02 Dec 2026 13:10:38 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a0f5d7sm360964916d6.37.2026.12.02.13.10.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 13:10:38 -0800 (PST)
Message-ID: <e74bbfa1-0772-47d6-891e-79d7181c1be4@broadcom.com>
Date: Wed, 2 Dec 2026 13:10:36 -0800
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
Subject: Re: [PATCH net-next V4] net: dsa: b53: prefer CPU port 8 for
 Northstar devices
To: =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <zajec5@gmail.com>,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Andrew Lunn <andrew@lunn.ch>,
 Vladimir Oltean <olteanv@gmail.com>, Jonas Gorski <jonas.gorski@gmail.com>
Cc: netdev@vger.kernel.org, Rosen Penev <rosenp@gmail.com>,
 =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>
References: <20261202103450.24657-1-zajec5@gmail.com>
 <c7984fbb-fb37-4eb5-818b-14f11a709d3f@broadcom.com>
 <0d4b60e7-8e75-4419-a790-1c4b7069ffcb@gmail.com>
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
In-Reply-To: <0d4b60e7-8e75-4419-a790-1c4b7069ffcb@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

On 12/2/26 12:32, Rafał Miłecki wrote:
> W dniu 2.12.2026 o 21:13, Florian Fainelli pisze:
>> On 12/2/26 02:34, Rafał Miłecki wrote:
>>> From: Rafał Miłecki <rafal@milecki.pl>
>>>
>>> Port 8 allows using all switch features as in opposite to ports 5 and 7.
>>>
>>> Signed-off-by: Rafał Miłecki <rafal@milecki.pl>
>>> ---
>>> V4: Add check for NULL pointer
>>>
>>>   drivers/net/dsa/b53/b53_common.c | 27 +++++++++++++++++++++++++++
>>>   1 file changed, 27 insertions(+)
>>>
>>> diff --git a/drivers/net/dsa/b53/b53_common.c b/drivers/net/dsa/b53/ 
>>> b53_common.c
>>> index ee2d27732c0c..53625090131e 100644
>>> --- a/drivers/net/dsa/b53/b53_common.c
>>> +++ b/drivers/net/dsa/b53/b53_common.c
>>> @@ -758,6 +758,32 @@ void b53_disable_port(struct dsa_switch *ds, int 
>>> port)
>>>   }
>>>   EXPORT_SYMBOL(b53_disable_port);
>>> +static struct dsa_port *b53_preferred_default_local_cpu_port(struct 
>>> dsa_switch *ds)
>>> +{
>>> +    struct b53_device *dev = ds->priv;
>>> +    struct dsa_port *cpu_dp;
>>> +
>>> +    /*
>>> +     * Northstar SoCs devices have 3 Ethernet controllers and 3 CPU 
>>> ports:
>>> +     * 5 (IMP1), 7, 8 (IMP0). This design was meant for dual IMP 
>>> setups when
>>> +     * WAN traffic goes to port 5 and LAN traffic goes to port 8.
>>> +     *
>>> +     * While all 3 ports support Broadcom header, ports 5 and 7 have 
>>> their
>>> +     * limitations. Features that relay on trapping to CPU (e.g. 
>>> EAP, STP)
>>> +     * won't work when using those as CPU ones.
>>
>> typo: s/relay/rely/
>>
>>> +     *
>>> +     * Prefer CPU port 8 if available.
>>> +     */
>>> +    if (is5301x(dev)) {
>>
>> Appreciate you want to be somewhat conservative here but the list is 
>> much longer, in fact, we should probably implement this by exception, 
>> the norm is to use port 8, and the exception is to use another one.
> 
> I'm just not really familiar with other hardware supported by b53.
> 
> Are you aware of any devices that this logic shouldn't be applied to?

Except 5325 and 5365, and some odd combinations where there is an actual 
ned not to use port 8, see 
https://lore.kernel.org/all/20261130-b53-bpdu-mirror-v3-1-3d82c0e0571f@telaak.dev 
then I can't think of a configuration where it is not done. With that 
said, I would go with something like this:

static struct dsa_port *
   b53_preferred_default_local_cpu_port(struct dsa_switch *ds)
   {
           struct b53_device *dev = ds->priv;
           struct dsa_port *cpu_dp;

           /* BCM5325/5365 only have CPU port 5 (port 8 is an alias) */
           if (is5325(dev) || is5365(dev))
                   return NULL;

           /* Port 8 (IMP0) is the fully featured CPU port. Ports 5 and 
7 ... */
           cpu_dp = dsa_to_port(ds, B53_CPU_PORT);
           if (cpu_dp && dsa_port_is_cpu(cpu_dp))
                   return cpu_dp;

           return NULL;
   }

-- 
Florian
