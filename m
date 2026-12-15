Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797366808;
	b=hGoSQVcJ58mbamOZv8y4nuHFzgt2VUSnKwnSXeePwU9ydt7ktCQ+tv/M3RESwFQk19O9
	 6WykFfg1A4sXy/9mgtHs6ae/anUReVThQGOiBpc1QaD3aypLJSEr9lKdyQpN33NlOqcu4
	 Ot8FXwF6iqwuPpCdhl0QZ1Vs1f1PM7U938OSYaKGTlEvypQ2BkuADqlOYiq81XU3cq2X6
	 Mua5gF6sQfqtt6fEN21leWRWcl5ADaa7mdSf4+1EwXQkVsLG6wkCbL0iB4Pj8QTqxWOnC
	 tgTEqxhLjrHV00vbwUmWFXQQKEoGF+rq0oT47Tjgh3Qst192IwwINDYqhtoKkAlvsOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797366808;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:Autocrypt:Organization:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=kPVEC7mUk+iqMo8TlK9/K6M3WTgO6hwjxbsn9Hk1NvQ=;
	b=ThX0ZxbeSsZyQmZYLnj3pODvLW1yrkDIsR1G4oe+vCMqu1WUBdZ6X5wJkgk7EW2IyS4h
	 LdXoMsxDMuzVohJnJLLWF341bDB/mekShbExtnJzLz8NZA0MG3BcF+a8/jMKhB5/Pm7zP
	 D7tc9lA6SFL8YTYNnICQWrPfK0qsrBih1d1jFa1NU9KzlFzfUcyvDYNrwoLsqjNref2kv
	 gKCL5ilN44J97ctPNrdiwOlMCP85NZvpS3nmCPhRkITpxS2X6FZKyrmjjTrv7J/dqOjPT
	 DLnDIC0W0XwWA2bJZSEK4FKSOvb5lKdD1xnXzTzhy3tnk0ZgVO+tLnZVgqBpbOIAWBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=openvpn.net;
	spf=pass smtp.mailfrom=openvpn.com;
	dkim=pass header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=L+SA2Icv;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F311606A31F
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 20:33:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F311606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=openvpn.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=openvpn.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=L+SA2Icv
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4aa5833c263so906960f8f.2
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 12:33:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=openvpn.net; s=google; t=1797366806; x=1797971606; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:from:content-language:references:cc:to:subject:user-agent
         :mime-version:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=kPVEC7mUk+iqMo8TlK9/K6M3WTgO6hwjxbsn9Hk1NvQ=;
        b=L+SA2IcvOsZO9seP2Xl2J7BoItOm5UMrYxMFk4+/9q5JUd7XdKgOKMwHKRZJ6BLchC
         YPWh5M/qf4xneWUWwu+VkaBI/52eMJwN8ioAYFf54re3TX45mYq/lTBkp9cVzloMukeI
         oQ+YzhXLLETsDBcw59PpPNaKhr9X/QIInfp6/4L3Yhjg9kZTqZnvi0HMMe2kRvBdzvQV
         yt+lcf6vh/CcQLapF52FE2re/LaDCZ8a4TmISAabfy9S/bwTHRa9GSDZgOUEXUPUibDD
         +aaW+WkYmRhfN+t/4X/1+uhv3D+7iKHaxdu6d7FjIvxRmTtXMtgc4K07zs7xatvzqSZP
         E07A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797366806; x=1797971606;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:from:content-language:references:cc:to:subject:user-agent
         :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=kPVEC7mUk+iqMo8TlK9/K6M3WTgO6hwjxbsn9Hk1NvQ=;
        b=e5lNXB+dE7hxJFUY8N2+raA7EHJlQRBuUhDDp6ATg9iKNfEQmxuE2dWtTtXX6NtFmG
         MbyA93aSBiMsjKOipK4FIGNJvE6NOyEY8aDc4LoaDKfr+LoKc3A8zN0KOP1PEIhxrEA8
         yrsDY4m6+/WdmNgGe4iLSoQzKCIF9uQh0p6gofKb2bCcAFqiZOoGJ9TZX4rjALHvGgRK
         WjHcCE5EtwEoEEw3Q0+HHLWuIvjBRqN+HYA0pb+K88LiTk7XY/EdUjs1+ez+QoED4LyU
         zznWvjKMhZagZRb39u2BGfqbZx9sySR+mgiRldeRRgRfUFCpIdBo71cXcjFl4nkFgXty
         95iA==
X-Gm-Message-State: AB4q+uHJNt5P1K5UBSuuCPYEHr6LV6pzbMaxznC6PtWjCDmTUDqtqH3/
	3r0YufhFl7S0r7/eBxzC8RiR4y0iuhO8R5G/seLERQG4YYmsrQey9foUUVrnyLcNF6e7Ucn55D+
	CWTsCnuES6BLjKret8mGFOxpiYSSqqMLLSYahbVB7+dzOsyHEi4A=
X-Gm-Gg: AZFdTZekWeRQgfB17PXXz+aPYN2FyggdZmLAcnFl3n0HNxtpqWnKEwevRvegohfr958
	Si1ZYpQIOIgAyz2x2nmKmOjxf7sK0IncM7EKRG4FyPI0ZdaVbz3ZbNRRkpy2SdSjd6heHbG4Rb4
	nDzPiJbe37TptqX3nix5+PZJiWaioeuPbazfpQsalRevrJ8rsbO6ZzzjGeYqtlJkzxgLjIKiKH8
	u/1kXdIALjD9CwovB0nbo4iEUXGBiJNfdRtnOgodraHZdreox6qwpHtEviX3zD9RFyGdH1VyAyz
	XIbWfOTdlE/q0N3AJDXPnbCn8jB+11jjgFJNS/NWtCjvkm74zbkIr5GY0OoALW8MEWor19m9CJz
	wR5LN19tI0egHz+dOaUMSfidg0kj+y+xbHgDq5B7/gmZfm829ETaKJn2QZW9plcM9i4a70FHO5/
	Kk7hg3Pe9FJ21Vtd3Q7pDBSjNYkFfJ08kC4pkG5nqWRTOZ1CdzMVv/+a9ndU2dpaZTPym/eRagh
	RUm+7EAblFbaxWLl3Q0gQtyivdK+b3myT0YbuiIGhf/0iB97O4msSGDoGICyijGP17N+t05F/qA
	iwpoaPlsBuqtDbkUIkRFLmFE1HFHEh1iNlBBWATGduH9atmGBbLNdVU536NWWVSzcEKVJTOHmZc
	NJqbCvNZR2FQr
X-Received: by 2002:a5d:6f0b:0:b0:48d:ee35:b3fe with SMTP id ffacd0b85a97d-4ea7a7921d4mr116041f8f.8.1797366805930;
        Tue, 15 Dec 2026 12:33:25 -0800 (PST)
Received: from ?IPV6:2001:67c:2fbc:1:300c:9ce5:c06a:425a? ([2001:67c:2fbc:1:300c:9ce5:c06a:425a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c76csm737428f8f.28.2026.12.15.12.33.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 12:33:25 -0800 (PST)
Message-ID: <0df3bed0-2265-4ffe-85f0-feea71edd2fc@openvpn.net>
Date: Tue, 15 Dec 2026 21:33:24 +0100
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
Subject: Re: [PATCH net 4/4] ovpn: recheck UDP socket family before transmit
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, sd@queasysnail.net, kuba@kernel.org,
 pabeni@redhat.com, davem@davemloft.net, edumazet@google.com,
 andrew+netdev@lunn.ch, ralf@mandelbit.com, stable@vger.kernel.org
References: <20261214135827.1480856-5-antonio@openvpn.net>
 <179734349339.3136.2817664099477785453@kernel.org>
Content-Language: en-US
From: Antonio Quartulli <antonio@openvpn.net>
Autocrypt: addr=antonio@openvpn.net; keydata=
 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
 ifS0+hzvnPVD9wXa9kdjO+0H
Organization: OpenVPN Inc.
In-Reply-To: <179734349339.3136.2817664099477785453@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 15/12/2026 15:04, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 1 · Low: 1
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] ovpn: cross-family RX float causes peer deletion in
>    ovpn_udp_output()
> - [Low] The comment in ovpn_nl_peer_modify() (drivers/net/ovpn/netlink.c)
>    is wrong once this patch is applied.
> 
> --
> 
> ovpn: recheck UDP socket family before transmit
> 
> This patch makes ovpn_udp_output() check the socket family against the
> peer remote family again before picking the IPv4 or IPv6 UDP transmit
> path. On a mismatch it drops the packet with -EAFNOSUPPORT and schedules
> peer deletion with TRANSPORT_ERROR. TCP now uses the same shared
> transport-error work item instead of its own deferred delete work item.
> 
>> diff --git a/drivers/net/ovpn/udp.c b/drivers/net/ovpn/udp.c
>> index 055cdb1bee13b..b61df89453913 100644
>> --- a/drivers/net/ovpn/udp.c
>> +++ b/drivers/net/ovpn/udp.c
> 
> [ ... ]
> 
>>   #if IS_ENABLED(CONFIG_IPV6)
>>   	case AF_INET6:
>> +		/* IPv6 remote on an AF_INET socket: the peer floated here via
>> +		 * another socket
>> +		 */
>> +		if (unlikely(sock_family != AF_INET6)) {
>> +			net_warn_ratelimited("%s: peer %u: IPv6 remote, IPv4 socket\n",
>> +					     netdev_name(peer->ovpn->dev),
>> +					     peer->id);
>> +			ovpn_peer_del_transport_error(peer);
>> +			break;
>> +		}
>> +
>>   		ret = ovpn_udp6_output(peer, bind, cache, sk, skb, key);
>>   		break;
>>   #endif
> 
> [Severity: Medium]
> Doesn't this turn the cross-family float described in the commit
> message into a way for an on-path attacker to tear down a peer?
> 
> The outer IP and UDP headers are not covered by the AEAD. By the time
> ovpn_aead_decrypt() runs, ovpn_udp_encap_recv() has already pulled the
> UDP header, and the associated data is only the OVPN_AAD_SIZE bytes of
> the OpenVPN header. ovpn_udp_encap_recv() then finds the peer with
> ovpn_peer_get_by_id() without checking that the receiving socket is
> peer->sock, or even that it has a compatible family.
> 
> So someone who can observe one fresh DATA_V2 packet from the client
> can deliver its UDP payload to the other-family socket of the same
> instance before the original arrives. It decrypts fine and passes the
> replay check, and ovpn_decrypt_post() calls
> ovpn_peer_endpoints_update(), which installs an IPv6 bind on an AF_INET
> peer (or an IPv4 bind on an IPV6_V6ONLY peer) and sends a float
> notification to userspace. The next packet sent to that peer, which can
> be just a keepalive, then hits the new check in ovpn_udp_output() and
> ovpn_peer_del_transport_error() deletes the peer.
> 
> With a same-family spoof the bind is fixed again by the client's next
> legitimate packet. Here the peer is gone and the client has to go
> through a full reconnect, all because of a single redirected packet.
> For the IPV6_V6ONLY case this is also a change in behaviour, as before
> this patch such a peer was not deleted.
> 
> The TX check is still needed for IPV6_V6ONLY being set after attach,
> and dropping the packet is clearly better than the oops in
> ip6_dst_lookup_flow(). But would it make sense to also refuse the
> incompatible float on RX, either by ignoring endpoints of the wrong
> family in ovpn_peer_endpoints_update(), or by checking the receiving
> socket against peer->sock in ovpn_udp_encap_recv()? Or is tearing down
> the peer from TX the intended behaviour here?

This patch turns a kernel crash into a controlled peer teardown: without
it, the very scenario you describe (a single DATA_V2 packet delivered to
the other-family socket of the instance, whether redirected by an
on-path attacker or sent by a legitimately roaming dual-stack client)
oopses the kernel in ip6_dst_lookup_flow() on the next TX. While not
optimal, we consider this enough for the scope of a fix to net.

The IPV6_V6ONLY branch was not crashing before, but it makes the TX path
consistent with the check ovpn_nl_peer_modify() already applies when the
remote is configured via netlink, so we still consider it acceptable.

Refusing incompatible floats on RX changes the float semantics, so we
prefer to move forward with this patch as is and improve the behaviour
with a larger change in net-next.

Regards,


-- 
Antonio Quartulli
OpenVPN Inc.

