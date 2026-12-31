Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798737476;
	b=vrBWRdd9i8T3pF0EIQDppvT9p2cu6tkG/ssiq8KLqctEI40NCitaGdp2qHfSvTz7epd9
	 5XwLWXKuvELQ5ebFy+M5//b6VRMOREBGffzd+OHJfchQkF63J4vhjPPBHT+7qmV4IIp5q
	 qZ3MqU828ByUy0lUveEKKM31PJg6u6VC5S5M9QBdd72XntRRhWQKgQWK0DC+U204KpqCf
	 6+VnS8haS8eHn7fAinbhvHDPVkPTOz1VCqwcD/CWsCVXM/3vR768obu8WmsEueLCVlmHa
	 IUhopxYiIBM/9hE/xo1it01NjYYQffD6Ad1A3C0b/w3gN1B1UDyrfxLC8ltR9N3hI6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798737476;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=rMIznxYHlo9mfOYfCJ9jsiw/QeVN8tIdK3WCNJe2N+o=;
	b=JaDOHJHnVUt9phtzhklZHNAyKVkhaMfyV4VwnjwIQXQvfS5bYtq8Lb4wswfEmHV+v5SZ
	 LOAI2JTln5EEGOignMmd1ty0ENq5mHy4StMIgz7jVNX3Hku/M+wKoKgB1m4adAGN2PsRK
	 75JDf5lFDKB6f+A4qZUQEpFeIC6v2yvLBXDJlGtoNqpV0wvAMyBemQ81CGlE7w6Tv7EW4
	 uaNWNH5msgFPC50me666kg+UkhvA3mXJlT/s8bLw7VmnUvgCDxGBIEat2UsVsjv0w3ecT
	 XX14o5BwctEAPcte672fVqz/LqbDbiqRa0hy5r3npCETz7rSJmd6JKNQ1eEGeq6O/qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kinetics-systems.ch;
	spf=pass smtp.mailfrom=kinetics-systems.ch;
	dkim=pass header.d=kinetics-systems.ch header.i=@kinetics-systems.ch header.a=rsa-sha256 header.s=protonmail header.b=cz8ARGc7;
	arc=none smtp.remote-ip=185.70.43.97
Received: from mail-4397.protonmail.ch (mail-4397.protonmail.ch [185.70.43.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3A11606A31F
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 17:17:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3A11606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kinetics-systems.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kinetics-systems.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kinetics-systems.ch header.i=@kinetics-systems.ch header.a=rsa-sha256 header.s=protonmail header.b=cz8ARGc7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kinetics-systems.ch;
	s=protonmail; t=1798737472; x=1798996672;
	bh=rMIznxYHlo9mfOYfCJ9jsiw/QeVN8tIdK3WCNJe2N+o=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=cz8ARGc7Yp7a/NWtm9MMaYHvPrmzc6UuewCqMeD1fYOY9PvebLpt8PMf094e7BT+4
	 ePJMRJxvkGfVDcvYFOKc2+TnXNGKXG93bvgJ6AV5PF7eEsHnJCnKczMh7PVIOcox80
	 +j1GY2FJNO6v1MSjsabrbvmVeTpABieAZJU26/dOZw6kvo0aOLMW8DRojhnGzyMLs9
	 8mmlcCkubZmjgh59Qnc/ZtGMjaSJqrYHf+IRqw1bJHcZd6nbdSUI37JNKuanbW2y7U
	 VCW793eANZHH4BP+ggvpGahS86su3poMTAD18y0TVJNuSCYngF2jVadI412+KdpmRm
	 +Dbq7E7nE4eBQ==
Date: Thu, 31 Dec 2026 17:17:44 +0000
To: Hangbin Liu <hangbin.liu@linux.dev>
From: =?utf-8?Q?Daniel_L=C3=B3pez_Gala?= <daniel@kinetics-systems.ch>
Cc: Jiri Pirko <jiri@resnulli.us>, Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org
Subject: Re: [PATCH net] team: require CAP_NET_ADMIN to join the change_event multicast group
Message-ID: <179873745553.1792554.10254640059281683958@kinetics-systems.ch>
In-Reply-To: <azYL-83qanr23jcK@fedora>
References: <179864662381.3979270.10603040572603256224@kinetics-systems.ch> <azYL-83qanr23jcK@fedora>
Feedback-ID: 224196780:user:proton
X-Pm-Message-ID: 7b6daf12aa3c54ba121ab6b31b64a19d3a909810
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 31, 2026 at 04:02:03PM +0800, Hangbin Liu wrote:
> Hmm, do we also need to update Documentation/netlink/specs/team.yaml?

I don't think so. team.yaml has no mcast-groups section, only the group
name as a constant, and team_nl_mcgrps is written by hand in
team_core.c. The gtp patch changed gtp.yaml because the group is already
listed there and no C code is generated from it, unlike team.yaml.

I tried adding change_event with uns-admin-perm to team.yaml and running
ynl_gen_c.py. It writes a second team_nl_mcgrps into team_nl.c without
the flag. On a similar handshake patch last week, Jakub said the C
generator isn't expected to understand those flags [1], so I'd leave
team.yaml as it is.

[1] https://lore.kernel.org/r/20261226100431.6fb72dfd@kernel.org

Daniel

