Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796290658;
	b=klUmMv7a47zSZ5UfQtuqZuJelJPtnM80dxRrcrkFCUDgceYg5m1pKYJ0lBuObfjVol73
	 TX3wgFqgFTJ4s8f8Y3Ic+Wkz1t9PNni00oLAwZ4T5eOpzFvMMIr5cpOKktff0vJzLN7S2
	 7+6Xy3bHREifoi7VegwuozCT++lRQbYCrbyxwbKwUo8xa528Kspmp60AXB0JQOW6rXDm6
	 8avuowNAnXbEQFF55iIyngJbb1aoGeMW18BzUHOhoXolK+LykOncNIQ1Qx+q+K8B1KJW3
	 TXWRHg4Qxmnqkwf6gLNTmdchQyJ5P4NdPStvMBzAfRc+opZoyN7+o5a81O9NCpMo3Mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796290658;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:From:To:Cc:References:Autocrypt:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=y9xw2jDcNdKECLm8Z7/87bFBWG8g4ECQlKfgD3EVVxs=;
	b=r2GvQ3x3XpAafIjiP2SmeR83msX13KIv6Us727UP/la1sMRH4JwY31F2F4istPwPTvNm
	 HwwwK0SNXwl/3A5ax6VNDZYDkswBocY+q8KsP4yV+oEC9tfuv4cgphEgCxo4A94PMmkg8
	 INO4o2OmkgS9B40qBKTciwbLUZynX+JqzpclwCnsOWis6p0047J8VzyHbNde2hVW483MG
	 rBbTrcoXy+WegNg9ayZ8d8iZpY+vVcvzOTmkuSVnV8hWXSCFGp3+rwjW3VTm84z/GXZ4R
	 FxGkC2iENk959k3VuqULfbSHR+Fm7xr5X65KKtmRAITYlGpyslg8yAk4mOidca2eLbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WUqVERds;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06B37606A32D
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 09:37:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WUqVERds
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B50931F00893;
	Thu,  3 Dec 2026 09:37:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796290657;
	bh=y9xw2jDcNdKECLm8Z7/87bFBWG8g4ECQlKfgD3EVVxs=;
	h=Date:Subject:From:To:Cc:References:In-Reply-To;
	b=WUqVERds4kPFeKur/pz2PpFLYmv8NSImIW/psqm+W2JAaSuC97/NwbhZNYYDdbrvw
	 iRlI6D0WunuCkH7qXa86iRq6EfavbYUqMtCeQOY27MemuQTrgiE53wxpWhF7C8zRoq
	 1WEXYdyj0QuE6g01hGY/6Fd/mnZVV3XqPEp7AKoFhbcZgoHJejfe+MnM6/HE1wjnm0
	 xRL+8Vptx/slBjCKKHzSv08o9ed5gkEIEf9xqfChqcQ/c0QVuvITDx2LTLaouxXkFf
	 97o3ICdp7FEkNyYLDE5ueAI/52g+fibnYjA0/gJtJl7GZQ9MW5mUjo/RmWW1pkgQfT
	 wTZYLNcm6wXsg==
Message-ID: <549b8f9a-f175-451f-be60-97ecb8a3d092@kernel.org>
Date: Thu, 3 Dec 2026 10:37:33 +0100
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
Subject: Re: [TEST] Google's Netdev-CI: missing results
Content-Language: fr
From: Matthieu Baerts <matttbe@kernel.org>
To: Sheena Mohan <sheenamo@google.com>
Cc: Pin-yen Lin <treapking@google.com>, Netdev <netdev@vger.kernel.org>,
 Willem de Bruijn <willemb@google.com>, Jakub Kicinski <kuba@kernel.org>
References: <26fb4276-5615-45fb-9cb9-fa5e872d8e7b@kernel.org>
 <0469d224-3baa-48c2-9d28-ac0d9fa2ec73@kernel.org>
 <CAHwYsirFS4nAuvXQA-eOgqq8n=29tfvvUvuk2QygrbCt0pcz3w@mail.gmail.com>
 <CADWJPTvhKh9twnA3Hs8w5-yA0uq6wnY=eXANf4hT4jjmVOz1Ag@mail.gmail.com>
 <b3795455-a237-48a0-890e-97165d218260@kernel.org>
 <CADWJPTvOQnFreBBRJdhhSX5vdp7pCh7VrVJFrGEDJdC=RpfW8Q@mail.gmail.com>
 <b5c9e1c2-bc02-4b47-bcbd-a660f86410ca@kernel.org>
Autocrypt: addr=matttbe@kernel.org; keydata=
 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
 lzVbFe7fduHbABmYz9cefQpO7wDE/Q==
Organization: NGI0 Core
In-Reply-To: <b5c9e1c2-bc02-4b47-bcbd-a660f86410ca@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Sheena,

On 24/11/2026 17:08, Matthieu Baerts wrote:
> Thanks for that! I just re-enabled the IDPF remote while you are looking
> into that.

FYI, the IDPF runner didn't get any results in 2 of the 3 builds from
yesterday. I didn't disable it yet. Was it expected?

> Note that I kept testEthtool test ignored because it seems to
> be failing for more than a week.

It is no longer ignored.

Also, I had to ignore macsec-py and vlan-py tests with GVE (joining
bond-options-sh which is unstable for a while): since the
net-next-hw-2026-12-01--00-00 build, they appear as 'fail'.

I don't think this is a kernel regression: in fact, they were already
failing before, but they were reported as 'pass' to NIPA! e.g.

- pass:
https://gve-netdev-nipa.static.usercontent.goog/results/202611300808-36c735af-cb9e-4980-b532-4b13683c55e3/vlan-py/logs.html
- fail:
https://gve-netdev-nipa.static.usercontent.goog/results/202611301611-3f647aa8-b1ed-467e-b00f-14ade3a024f8/vlan-py/logs.html

Exactly the same content, but not the same result on NIPA's side. Did
you fix something on your side? Are there any other failures not
properly reported to NIPA?

(About the failure: The failing step is always a ping over a software
VLAN interface ("Destination Host Unreachable"). Maybe the network
between the VMs drops VLAN-tagged frames? If so, these subtests should
probably be skipped or marked as expected failures on gve-nipa, no?)

Cheers,
Matt
