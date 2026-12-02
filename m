Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796229444;
	b=UE3t9t5ep5BKqNMq6L/jLAHlVkEQ1H+ExJW3y5r1E4fzXROyL/9bYsXKFCFkFWv2iQMK
	 jfEDJaxLyswVgM1NWUVa9gcnyuBysXjo5KYpfENUS7nroJgU8aEZ1IqH368SV1kMfGhdS
	 fUmqPSm2Yn2HM0SrKkKaF1BK9ur+wad1ADQkaLI/zaLJ3eFvY++VY02P0QJJxhP+tN1Mw
	 LRggxTnSZvV4j5PbfLTjFxI3+atBnrfOFWCO6Y/DCBlCqDXDMeG93BMgZQ/jFgjJaA5tA
	 gQNmoQ3BnK8FYGuwjHkTD0jRiInSVVGylajVYlA4KwrU4j0JRbBvFgeGuX80al9LY1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796229444;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/vI7mec7b1qpzMSUh4Za0C8BovOp16tjOWf0PolY5hE=;
	b=XByDgjRvC7rcmcviaSqUuIjNHkFCkBGaz8VPIV+HuUpo9K/jnxOfBNVDt6d6MLml+2M+
	 tRpaSptHhhsM9C4QW+Xw9+w1w8YVeokuVHKDy+2Z40y0WXlaizwyJH6qj4SNAj1+Oo7cX
	 ssFD6A75jrTCYIcrdnUxpAKUEpWKj90lh8jMNN04uzSMBkEo523dMRsbrCcGrVl6IH+/d
	 xah7vg8uetO2jxB+/dYnkxGSuZdb0el3w+MDruxDXqzi3SyzzQdqStWG+cm/Z9q4rxsHp
	 QC9gcbF480x7y/poQsu3c4y064eCcTiiSwDQFSJAwQNGoHY3N1ayNnEUr3SLU9kyMzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=VcJsyUGf;
	arc=none smtp.remote-ip=209.85.219.45
Received: from mail-qv1-f45.google.com (mail-qv1-f45.google.com [209.85.219.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A582D606A31A
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 16:37:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A582D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=VcJsyUGf
Received: by mail-qv1-f45.google.com with SMTP id 6a1803df08f44-9213fddb596so105880216d6.2
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 08:37:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796229442; x=1796834242; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/vI7mec7b1qpzMSUh4Za0C8BovOp16tjOWf0PolY5hE=;
        b=VcJsyUGflKbFQu0KXayzpvRdXn4eO/XA0Ca12kUkW2Pp5g8eqZmlxDJubqF38Luyeb
         Pq3qcixP1PKRR1oFCw8YTbKH7VpR0NuHCwymNaL8HYG+f6aEKQI6wfC6U+yW41S40ret
         eeENS0rGfiS0T8XXMx0QHMLpxzrCmWGb6baMKObcUAC1B1UZxwLvt2vDC3Cih8uh90g0
         aVwMSIxDigD+D4SuzuDmtxcQ9JFA347Cu0Vv+BAryJ8xpE9iWyEo5mZI4GejdSvD/Juh
         OUdLDBZZ/7OnndWl7vMMwl13DQ29vlu8znYw0EiMC1UXcJj9x8G7gVcalFLQnzdOoWy+
         lEQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796229442; x=1796834242;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/vI7mec7b1qpzMSUh4Za0C8BovOp16tjOWf0PolY5hE=;
        b=KMA8vwtj5W9986NH6o0ryrNjgR0oEWnuCw4jYMbkb+7dKhqghNHNEi9zJcwGvN/6uy
         doukXBFUq/x24MMCfmFKdWcbE1iOd7BQ1VlCLowEMk85Y1eDvJ39BBfH44tQMS6zoQEa
         YK99rcMn0F4H9VYgPqXukwt+e2QqeAkJvT+H7yQlFtAU1rtHxGY4abLWMdVpf0gTjsw3
         vlSHptdd0ukaiL5jvIoTEwZAXB7svwQdbX1TBKH4dx4fhuc0ScYkj1AlaZelDefob+2D
         XielCLsz4ulZ2MRMLfNHcmwogik41K/hg28WiyIMP2GL0/WAGOsU6yTr4lBxTD/rXH9k
         5eKA==
X-Forwarded-Encrypted: i=1; AL+hErFg0rOXzoZNLAZEsZdQirXOigNcHIvcEokvaowWpRXz3XRiueapZKIZpLCnZ87JmCCbq6xN/Bs=@vger.kernel.org
X-Gm-Message-State: APuU4Z9S+W5ZS4dNzahu0YROQm7FpoiX20RspSPQ696Uq7WdhxblnKdk
	3pm14kjk67ZUUuqAbWH9IIgyP1whFfk0vZuxJfL4E0XJBI90IkEAuHb3JaZcD1bDt24=
X-Gm-Gg: AZFdTZe7OtmAsm3ULnEewB2VPP4lfDCYDxHs8sOMrHwBvr24uTCVPI0ryQUWb1cQh+B
	fAYGr56pZxRbpMyUOyfORYhM2wOu6vZOC1+C/xD2ZLLjl3CiuKMW+O1iEh2qLX0ddSZ7CeDNoXC
	RRVGo9P1ZMaiPisfwUBZKKZEVQ/SKhVd5ZKvQ0RJBuYPB8XwETlmwV0kyJ7HkWQ0Q2SExQHV/Dy
	30v5AjCET8SOL/vQTQ/J/CkiFvFbVLr4T7qvORgFMpbv84zwckQPTOoZf1Ne5E90xk6RU+m3RLd
	nO6CPAYunXFwO/J96pnd0llEFuoZ2Nt0VQuVeGKSZUHr9TzAc/5+C2pGQK6831xtnDtmzD2FOXr
	uSm8gzr6GcEE01UFXR0cK+Wfk31Fv3Q186Jvil9kt07smJhLOh99TpHbVWm7lMbRzV8Z2OCsf/N
	X4BKypBi5jXLogr8Kf/ZUBNGnJVd1pGvN48iDynj09bLLRFZKVbMkeIgDKqSNSa30G20mRDFa7/
	2ubGKXJEYMNbk9Dc6j7a75D7b9IYgEygH8xqXSO8rXOROhDiufeKIbgc39dshyHC/cOJo2y56QM
	Mk1aLobMMlGWtXaKlLX1ZAosdlQzYNZNB/RhWw0obAdiPAoMDgs/H7NYKWld/XV5MqwW3j7IcT4
	0
X-Received: by 2002:a05:6214:2464:b0:921:7c5a:dc30 with SMTP id 6a1803df08f44-9217c5addfbmr477683646d6.25.1796229441504;
        Wed, 02 Dec 2026 08:37:21 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:9fd:9761:5b78:f32c])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a0a454sm352133576d6.35.2026.12.02.08.37.20
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 02 Dec 2026 08:37:21 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Tung Nguyen <tung.quang.nguyen@est.tech>
Cc: "David S. Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Eric Dumazet <edumazet@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Jon Maloy <jmaloy@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	netdev@vger.kernel.org,
	tipc-discussion@lists.sourceforge.net
Subject: Re: [PATCH net] tipc: reject service-range connection messages sent to a datagram server
Date: Wed,  2 Dec 2026 11:37:20 -0500
Message-ID: <20261202163720.48646-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202094607.219027-1-tung.quang.nguyen@est.tech>
References: <20261202094607.219027-1-tung.quang.nguyen@est.tech>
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

On Wed, Dec 02, 2026 at 04:45:41PM +0700, Tung Nguyen wrote:
> Closes: https://lore.kernel.org/netdev/20261129001748.78733-1-bugs@stellman-greene.com/

Thanks for the fix, Tung. This link points to my patch for the
duplicate discovery request capabilities issue. The service-range
report this patch fixes is:

Closes: https://lore.kernel.org/netdev/20261129144901.90934-1-bugs@stellman-greene.com/

Andrew
