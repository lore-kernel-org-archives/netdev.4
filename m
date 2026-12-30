Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798594637;
	b=BSWHwSTNUX9HP43Z+YQnznQbQPSHErxeAewfMdrrIsfN+UBASvMIpALY/u6g+K04chJe
	 Q1K90rZN0CQlJFMDkVQS2NU5ABZFAJL2fiymxGyzfeEp5h5IaAK9kw6ntoc4GodLMAg9H
	 gGYzGfScoAnpxdL5B1k2YNTOqgKVceX4U2ZjSdqNO0fgBYnrsPjWf4LCpLGIyWbX3+SGl
	 uQHYOOYbMohUY1b6bM+V1GJMJ/RRXWx0kSWRx1bd3rWugCBsLVAEfw2yCEVw0c0F+geTz
	 12WcsyrOAWBgjFBP3MEycEO4SSHtUIHfLN6jp68tFBFIdxsWrXp6p1AryJOCawGXk9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798594637;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=3q6y2rQ+DkFlaC+shRPu0hiV2CaNtLVJWY94mXUuOXA=;
	b=4YMzedjZMwWLBQxTtTX5KZ4aPHU+8fLozQNK1pKLIr1Nt/+FUJO0zw5wxHLQy5aajZZ5
	 yEmkW1jmu84+F9lJLo26QyJn8d4ZrZ1W2E1aWeu7Q3QuBgx3nOnHbVIhLcIhlRBc6MZLL
	 gYg0dp1fH3IrTk11PmL7CeW1+wv7Y8ccHjleKsAJqYkUf5h48WCS7rQOE5Cg6HwtML05O
	 z4a9O0v/rmshLZZe9cFqPS905TPt/N93Z6zhC91bq7S6upsWkAw7gzjdoJhJyQKbGANAK
	 r2MFpgWULC0u6h+aPiCGZG+9XL0neZdAGO393rgN+C/8BQqLZTtJWJJrWnJ4a+srCmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HP0Km8Xs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B3F1606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 01:37:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HP0Km8Xs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D69CE1F000D9;
	Wed, 30 Dec 2026 01:37:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798594637;
	bh=3q6y2rQ+DkFlaC+shRPu0hiV2CaNtLVJWY94mXUuOXA=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=HP0Km8Xs9oM1170qaXdycd2uWYTmwehR2TEE6y76a2I+/w9LiiWSfhF7R+q1VOWs+
	 MudA0TpAwpYVaG0rqbqPQBiLZxiY1hlm3EcJIcY0pKIZ0mug1Ih4a4gfVTwYEOmvJP
	 PPzB2oF+IFFeFh/9OcedmQOZWzoBkoLVfSeVqOwFrEEOfTUvzxo4jvHbRCopJ18IEC
	 t7qtpCwdBTFuFSMOA40et0HITrY+P2jUWXTsvoSi1vk17dVtWj+4dIt3rptw4DLuvi
	 a92X0UuSVSu9bXcD3MQjwMAG+oDBG+JRIRJwlHuM1gsNWm7wwQFhHwEAbCHRdpdkPN
	 ajpLQzzyU9EHA==
Date: Tue, 29 Dec 2026 17:37:16 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Olivier De Smet <olivier.2.smet@gmail.com>
Cc: netdev@vger.kernel.org, linux-m68k@lists.linux-m68k.org, Andrew Lunn
 <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Subject: Re: [PATCH net] net: 7990: do not wake the TX queue while the ring
 is full
Message-ID: <20261229173716.371aefbb@kernel.org>
In-Reply-To: <20261221153550.50992-1-olivier.2.smet@gmail.com>
References: <20261221153550.50992-1-olivier.2.smet@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Mon, 21 Dec 2026 16:35:46 +0100 Olivier De Smet wrote:
> lance_interrupt() wakes the transmit queue when tx_full is set and
> TX_BUFFS_AVAIL >= 0. TX_BUFFS_AVAIL is never negative, so the queue is
> woken on any interrupt, including a receive interrupt that arrives
> while the TX ring is still full. The next lance_start_xmit() then
> finds no free descriptor, drops the frame and returns with the queue
> stopped but tx_full cleared. Nothing wakes the queue again until the
> TX watchdog fires five seconds later ("NETDEV WATCHDOG: ...: transmit
> queue 0 timed out").
> 
> Only wake the queue when a descriptor is really free, and set tx_full
> when lance_start_xmit() returns early on a full ring, so that the next
> TX interrupt wakes the queue.
> 
> Seen on the MVME147 (GoMvme147 emulator), where a remote shell stalled
> for several seconds, for example while running dmesg over telnet. The
> code is shared by the other 7990 users (hplance). Not tested on real
> hardware.

At a glance looks like the issue Sashiko complains about (the main
non-preexisting one) is hte one Daniel's LLM also pointed out.
So lets fold the fix into v2.
-- 
pw-bot: cr
