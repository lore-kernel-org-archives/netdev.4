Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435405;
	b=1LSb63eyta/pFS4i6rhgP9knYQ8XCLrwr5i62GJXQhff+FoIpNE5+P8ksGG40Y2zM/FE
	 xEHNfCcP9cgke152GJ5U5nVyELAgOhJIV0t9Nx6eFIWf7wChBtJClPUBuaofJd4kZeeRq
	 MVuORrt9nYR7zaU+qV4AjiHcZ3mKLTvXNP8dwJqJ42ryAOB3JHw9UdsP5jLJ6nPCR6KNE
	 aruH3HzAZqxW+pwZv0WgZrP5akGj3ED5vIvbvXxcEjKglf3AICi1s3J6+wPdDUsUM7SaO
	 SdpYN809QK1o0VhJpjtYSdeVOsyUXaILPW6K+Nc3+eSmhNdXsJDgw9YsUNK8Hsew5Iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435405;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=1iLXZCPHAu1Y10B0Y0WBycDCEeyC8eQndIUbt98wkI4=;
	b=tF/Euj/JNua+tc+tX4yHCms0kO9fBtSIARkYWQFkcFxqfPk9SMOeycJI1FARelabf8Ye
	 k9wk/XgjF0BU/u0BVCLhns41k7kFjBnADl9LVTYmKYIZuUUPhgBSS2pd8CSDnq/09j5F/
	 iGzBcsVNACCKIMh4ON6lkvcE+Ik1RlQSFA/Q4PC6e2I8x0qSHq4oTw3eAD0lPt/eljVR7
	 ZmT0qj/2cdaNDfTX2wqjvBQhH/T9i5oc0ND8vyyJuGif34s10M4dJv4BJUTJDuhD44S+4
	 rdK1SyHTqUzG5k+UnwNSwTl/TN/2Um9LzEsDL7NtvRkW0cZ6iQbF58axuhk++NkDMCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YlSECyQE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F273B606A31D
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 15:36:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YlSECyQE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B0ABD1F01565;
	Wed, 16 Dec 2026 15:36:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797435404;
	bh=1iLXZCPHAu1Y10B0Y0WBycDCEeyC8eQndIUbt98wkI4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YlSECyQEBWQ/eRoTortEsXB/dKcQCVRQdRaKkdB1wZ9WR36RjQMkJ2SFQx+aQ1GhY
	 2Jt5jqtewmbw/Y2roRLUyv+bhXilgGo6OKi5C3F6fjWyLSotmt2LT4Qtn5TESVZThG
	 8EDKKP3f9IPK5UpjPUIjW8AZ36mJOGRL9Hlz1KFGeniCM0jHpyC/HzxxNnohmwWrYT
	 zUibstNcw+MP0cYEe8KeITs9cPRdEpYV8g58v+d2r3U7/ctJGdINnUS8e4+kruwHpS
	 qG0cxh7LE1GpICs3H1pHM6GSG/pWnyWr5yKKIhZHLVKNZItSUmIxlEdoP3fsxA0/oY
	 n3u5cd7sER+vg==
From: Sasha Levin <sashal@kernel.org>
To: Tung Quang Nguyen <tung.quang.nguyen@est.tech>
Cc: Jon Maloy <jmaloy@redhat.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	tipc-discussion@lists.sourceforge.net
Subject: Re: [PATCH net] tipc: drop tunnel messages received on the broadcast link
Date: Wed, 16 Dec 2026 10:36:42 -0500
Message-ID: <20261216153642.750334-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <DU0P189MB23694A34996A9E97C3336060C65E2@DU0P189MB2369.EURP189.PROD.OUTLOOK.COM>
References: <20261215170802.852106-1-sashal@kernel.org> <DU0P189MB2369CC3C713C6AB0C8CB7DD5C65E2@DU0P189MB2369.EURP189.PROD.OUTLOOK.COM> <20261216123014.2891644-1-sashal@kernel.org> <DU0P189MB23694A34996A9E97C3336060C65E2@DU0P189MB2369.EURP189.PROD.OUTLOOK.COM>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Wed, Dec 16, 2026 at 01:03:56PM +0000, Tung Quang Nguyen wrote:
>> This isn't about tampering. It's a remote DoS: one packet and the
>> receiving CPU spins on bclock in softirq forever.
>
> It is a tempering. As you wrote: "A peer can reach this with a single crafted broadcast-link
> TUNNEL_PROTOCOL/FAILOVER packet wrapping a BCAST_PROTOCOL message."
> The correctly-configured TIPC node never sends that  message.

This has nothing to do with how anyone's TIPC nodes are configured. On a
machine with tipc loaded, an unprivileged user can create a user
namespace with two network namespaces, set up a TIPC node in each over
veth, and send this packet from one to the other. The CPU that gets it
spins in softirq forever. That's a local DoS by any user.

>> Which earlier stage do you mean? The check is in tipc_bcast_rcv(), right
>> before the broadcast lock is taken.
>
> I mean during TIPC decryption.

Decryption tells you who sent the packet. It doesn't check what's
inside it.

>> It's one compare on msg_user(), which tipc_bcast_rcv() reads again right
>> after. We already drop bad packets from peers in the broadcast code, see
>> 2b66974a1b61 ("tipc: fix out-of-bounds read in broadcast Gap ACK blocks").
>
> That was also the same case. But at that time, it was the follow-up of commit
> 9aa422ad3266 ("tipc: improve size validations for received domain records"),
> I did not question how it was reproduced.

That commit is Jon's fix for CVE-2022-0435, a stack overflow from a
crafted domain record sent by a peer. It's the same situation as this
one, and it was fixed in the receive path too.

>> That doesn't help here. A node that has the key can still send the
>> packet and hang its peers.
>
> It is expected to help here. If not, something in TIPC encryption must be fixed.

It can't help in the case above. Both nodes belong to the same user, who
can set the key on both. More generally, a node that has the key can
send this packet and it decrypts just fine. Encryption can't tell a
valid message from a crafted one, that's up to the receive path.

-- 
Thanks,
Sasha
