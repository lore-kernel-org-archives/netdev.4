Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796823502;
	b=x+rWj2CO7ZUtPs7c+6trD0is7gjQZ6HLJV6WWs7DlkWeUcNFRD9FS7FDY94Mavr0Tfjx
	 Tx8ieA+uQDABrM1bQI6Srtm7UMcc/SNBXDWnvmDXglan4OqbTEx3ZR6yH4IArGWi62p8g
	 tE8HrKJpGtiUMMfan+ToQ+W4VjWKmssx/1Mns/1sJQiS54jAyalUK6s6Y9CCMq8pe6eDv
	 k3mDvMp3U4180LZqBn2mE80GBPLeTphXQMjP/bbSa+ZL/mmP7DpqXnDnHWOljrDfyVWby
	 808JYUMQA5ZSqqpBJ2k+UjiSeW302qjhMd/hsNyKs69id5HOmu5eLnxCLv822rvuWgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823502;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:Autocrypt:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=uqdKp7IZh4UVDhYJCESRdv+484A3VuOECljLmHp89o0=;
	b=xlFzuOvBT1H1Uc+l1yrmgqPC/EDyzlr7dqkJ6AJoL4vWRldbMSEMYTMOwWKL4RIw5WVc
	 fxQGHOu4eJDatFJfFNkGv5cQbJNPxBguXcOGcCRIyyutA/VFZAcSLTXY42ZAe5Bd3rARK
	 nbWrEBQ4cnsa4V8zc/KJavyg5GUifIUqUhgcRKNWEZyWxLhkyf1HojMoAz6Z34z9Tgq8l
	 9TC+G4bdHPBqa/C7Ewhnwg+r/57Lt7mKOP55stQ8Kah1LxHwNDAhqs5QLhD0rvXRMf08Z
	 NI4Nf7sy2LpGWTfkfhDPKy5czNd821wNmuDcxL1WITpn0RNWjVxH9cCbm97HDXl65Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DwN92TGK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC80D606A31D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 13:38:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DwN92TGK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B0DDE1F0092B;
	Wed,  9 Dec 2026 13:38:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796823502;
	bh=uqdKp7IZh4UVDhYJCESRdv+484A3VuOECljLmHp89o0=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=DwN92TGKAGHuVXoj0NnckiGKa42LR/C6jCMIDGKODM7mQY6d2/uN4YzMbjZ6CaCqb
	 zSjq8WNNEXApT+9jn1Bc5Zf0HMUojFwcDU+tZ2bDSwatXNKQ0a7wTpx5j6G/tkzorE
	 AygB4LYhTC0jfHN45taW+ynlYsF3yCiMJsMfzAj8rGXAfmL7ugGZkFff+v9huCZi48
	 DZPLW6oGkOSuzyZNH6QIlm3/S6xyZZZmm8oa88dMhdzHUjRcnLXj4CqlqfWLZo4T8q
	 eDiYnZhr2mnR1t24nTgLrXdfAjnNmKV34KA2HZcsdQaoOOvkTRSaGEqZxutGjLwBzK
	 IB2zuBTaFLxhQ==
Message-ID: <227d3a1f-cd7c-44e9-ba5f-3951b39acde4@kernel.org>
Date: Wed, 9 Dec 2026 14:38:14 +0100
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird Beta
Subject: Re: [PATCH net] net: stmmac: do not toggle RX VLAN offload while
 running
Content-Language: fr
To: Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>,
 Lai Peter Jun Ann <jun.ann.lai@intel.com>, netdev@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org
References: <20261205-stmmac-do-not-flip-vlan-offload-v1-1-5b3fa52c306b@oss.qualcomm.com>
 <5d6b1d95-d942-4cb8-b452-29f980223c27@bootlin.com>
From: Matthieu Baerts <matttbe@kernel.org>
Autocrypt: addr=matttbe@kernel.org; keydata=
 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
 lzVbFe7fduHbABmYz9cefQpO7wDE/Q==
Organization: NGI0 Core
In-Reply-To: <5d6b1d95-d942-4cb8-b452-29f980223c27@bootlin.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Maxime,

On 06/12/2026 06:56, Maxime Chevallier wrote:
> Hi Lorenzo,
> 
> On 12/5/26 18:26, Lorenzo Bianconi wrote:
>> The RX VLAN offload mode is consumed by the receive path: stmmac_rx()
>> and stmmac_dispatch_skb_zc() use hw_vlan_en to decide whether to take
>> the VLAN tag from the RX descriptor, and the software stripping path
>> uses the advertised RX VLAN feature bits.
>>
>> stmmac_set_features() changes that state at runtime, while RX NAPI can
>> run concurrently. A frame received with one setting can therefore be
>> processed after the setting has changed, which may lose a tag that was
>> stripped or duplicate a tag that is still in the frame. The MAC register
>> update also cannot be made atomic with respect to frames already in
>> flight without stopping RX DMA and flushing the descriptor rings.
>>
>> Since this is an RX offload mode change and there is no cheap way to
>> synchronize it with the receive path, only allow it while the interface
>> is down. Mask the RX VLAN feature bits back to their currently advertised
>> state in stmmac_fix_features() when the device is running, so
>> ndo_set_features() never changes the mode under a live RX path. A request
>> made while the interface is running is ignored and is not deferred to the
>> next open; userspace must bring the interface down to change the RX VLAN
>> offload.
>>
>> Fixes: 750011e239a5 ("net: stmmac: Add support for HW-accelerated VLAN stripping")
>> Signed-off-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
> 
> This triggered some new failures on the Netdev CI for 6 stmmac runners:
> 
>   - https://netdevci.bootlin.com/stmmac/outputs/941929-bootlin-stmmac-rk3568/test-outputs/24-vlan-py/
>   - https://netdevci.bootlin.com/stmmac/outputs/941929-bootlin-stmmac-imx8mp/test-outputs/24-vlan-py/
>   - https://netdevci.bootlin.com/stmmac/outputs/941929-bootlin-stmmac-jh7110/test-outputs/24-vlan-py/
>   - https://netdevci.bootlin.com/stmmac/outputs/941929-bootlin-stmmac-socfpga-agilex5/test-outputs/24-vlan-py/
>   - https://netdevci.bootlin.com/stmmac/outputs/941929-bootlin-stmmac-stm32mp1/test-outputs/24-vlan-py/
>   - https://netdevci.bootlin.com/stmmac/outputs/941929-bootlin-stmmac-stm32mp2/test-outputs/24-vlan-py/
> 
> The test fails precisely because we can't switch offload mode while interface is on.
> 
> Besides the selftest, is it worth fixing ? We may have an error on one frame
> while it's being actively reconfigured, I guess a lot of other drivers are
> subject to the same class of problem... Is it a bit too defensive ?
> 
> I may be wrong here, I don't know exactly what's the netdev policy regarding
> wether it's OK to have potentially one frame corrupt while the user is
> reconfiguring offloads...

What do you want to do with this patch? From what I understand, it might
be better to drop it, right? I suggest marking it as Changes Requested
on PW, mainly to drop it from the tests, but feel free to change it to
New or Rejected.

pw-bot: cr

Cheers,
Matt
