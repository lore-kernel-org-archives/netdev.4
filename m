Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796438793;
	b=rGnp4Y8lCrzJ5HCnnsQT8R6kuJzg0eo8rEx1GY7fu80Qy/C32MGnwNvIlYX9KMCKw9I9
	 mTyEqSYcswW2WetUI+oVGDrWxvBnlT0KzCffrsHJEhfI8Ys6qnygs+q6gyKAHEF/YiIJJ
	 WJ6C98EBxhU15RexruoY4qGnY128lJzEiwiqIcWw9IRgC5cVjbnPWw4gzobi7e6wj5Mow
	 bjG5ORFS3Yr24164Mq3riAfsWYsZMQ3nEHZHFlT0KE6bN8CoKlJxaRymbtvdjCkIJPKk0
	 Oa6pFUGTrKHRmTxcD1kOKsLvBtyxweVqrCdyVLTethFiM09M/DgMAs8oOxvrSZPd0tA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796438793;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jWnCV2IJnKhN6tFX6B1//53M70GRXixed0PZ9/TwAe0=;
	b=c4EtjxcwVxuXPUZ81M+yMEjtutBURQLbnKgvaTmIG7K5i0au5tHu4N5T9QrkjGd4J2I5
	 HP8Z0O5iFHB+C1qzCcKGpnsZFmr7AVHNJWq3VFiIxJBh+w8mEJSEaTZAf/VbmR5hZdAUZ
	 8q2RvF10gFiL1MRUtwY3qHmZ/rgCtVB7QKT+gpQHtr/T+s/dS7xqdqW3vC0Lr/rmNGYmx
	 kt1oz15TzjdJH05fP5uhfnHbnqDOA9Ff/upjBNhgJB1Xp5G2Leegu7eGKJrM0OPBLHW62
	 7ZkdQr1Iu+asOgHgqlU7Kiq3z3L3GwnKbS1ZklVsIMdzxxReO1duqudSg4rPZJn8o/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rWxc+777;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8EFC606A32D
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 02:46:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8EFC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rWxc+777
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38190551625so1887753eec.1
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 18:46:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796438792; x=1797043592; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jWnCV2IJnKhN6tFX6B1//53M70GRXixed0PZ9/TwAe0=;
        b=rWxc+777aQFi3D5/jqqNmihFssa035zNAjdi69bRVJXnZYIKAmRIBS6f8wvyX53h0g
         2OwJYArVCz7tdjc42kjp3WK5DQTOXtvJtCsruoK5UKImWDJ+bl8hLjaeWBCPpcLWgLMg
         1PntIzek/eCWBZ1ni8unHhtWGut/1fYtAtLxj2pcPLAdE54Uc3wO2BvJii7wuIwfo5kg
         6ay80jeyQzG1puynMaASvIfKrYmsXQLRNreGjj2Ncus2N7lWTRLfPcM6CCk6bZGYHtM9
         J2Io4R+7bnZeKwEjCuRPEbYtJWuE2v44hGeK7JB+ivROTIAbGl/y2hMDNn6WSEv1D6F/
         EKGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796438792; x=1797043592;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jWnCV2IJnKhN6tFX6B1//53M70GRXixed0PZ9/TwAe0=;
        b=wJn3NwiuRooY0iue7JyK1luA2TeNlRT49jAJQwBjKOAYZ0wrTZYtXUfWnM+O9oDTgj
         CXYb/Oh+RdeItoA/R3j919EAAx7H0yEGFFAItY0sjL3pIT4kMLESV58OWWlW6O/JnvLT
         RLMCNUfEfPryYWmDGuvyA+fIzK9tzQySWzXixzG2amswg0DAXyvpA7DRLyAdF2bHFXWY
         dp0uVxaUsoVg1RIIb8mRMAW2t/HEJfB0xfBt1Qsi4Sk80sh+VHyWuA8uPCoOomqX8J2i
         RAzF1fAbE2bM2HIV4KlvSM++2aVboD34O8cFhu2+leOSwSYa7NFYSoKJweqLfCW5lLBZ
         jvsw==
X-Forwarded-Encrypted: i=1; AL+hErEcTtwoJ44zb2G1f01WJv+4GSIQbzn5U4EOrTddjMM4cOP8pATsD5CguyP+nzwC3/H3u/NK++Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uGffMyMwUrPPE3YUzbQ8UK8cTnmbcnPUXJVdkzUY/TnmDbtK1nJ
	MuF1OB4TrXC0v12bdOArqRteA2q0afu19f2dQ/dbIN6nyoJiLo12eBnv
X-Gm-Gg: AZFdTZcS9DRKKj2zFWmdP0wLZKOrzQC3CujbJKVPQXpo+v8+/+mw2W3xcIm5yJWa4o+
	84+76ZMcezV97GzJ2HRWiy93PmfGa9NDfFjWfs0LOJBFGl7yu0fJi7mJOCSsKxAzY74dfV1tTA+
	JzeWh39VPle3UrWBX28oiuKKfWetg0gOsib82/bGNCqOasu5LIl08aN28uoN7MEsoTBFTZng+mJ
	Tw3/JNp7lq1XucV/+9ohp4WIw4FQ8w9Z9jkByHOVNQkeISAjfImrcxDFYZBmdpmlbA1ExMRmTlF
	Frb78kO2lp4HK2Q1FJbfdHnGv1NHGqIisqOppXJGHJR68wQSiknF4fQ/84YUBQ+fkHNq3aaBj9S
	X0jUkRjR8+AZWj8lKNLwWZF1HLLbhFBlXeg/X+rmIFJPn/oJjvYs5hyVHZ08nLWQIc78r2tj7Vk
	Rk5tW8pamu+Utmtu4BeLVanaG9Cvb/wjAm2LacsDwb7XEa2aB03kcVW2UhtT7i1z/HqGZRd0AIA
	Rl6a420CG8TNc1LxDs9b2xIQkc38dNDSTJlarXFAbTW7/I8gfvqZLXhOVKl09KEkDnY5ioC1uPH
	HNBo/C9OktaCZgOZ1doreJBB4Zv6ANpWNL2okl2jdsCfFtvp6HD0EoTpBSFzKaxnqxiYKvJIogD
	4
X-Received: by 2002:a05:7300:1899:b0:372:14fb:2573 with SMTP id 5a478bee46e88-387521946bfmr4946833eec.20.1796438792003;
        Fri, 04 Dec 2026 18:46:32 -0800 (PST)
Received: from samniyama.tailbcd61.ts.net ([76.20.4.3])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bb368sm17757010eec.10.2026.12.04.18.46.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 18:46:31 -0800 (PST)
From: Koral Ilgun <koralilgun@gmail.com>
To: koralilgun@gmail.com
Cc: razor@blackwall.org,
	idosch@nvidia.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	vladimir.oltean@nxp.com,
	ioana.ciornei@nxp.com,
	andrew@lunn.ch,
	jiri@resnulli.us,
	daniel.machon@microchip.com,
	bridge@lists.linux.dev,
	netdev@vger.kernel.org
Subject: Re: [PATCH net v2 2/2] net: bridge: switchdev: clear the hwdom of a port that stops the offload
Date: Fri,  4 Dec 2026 18:46:27 -0800
Message-ID: <20261205024627.3650670-1-koralilgun@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179634406290.3146.7449604759040986420@kernel.org>
References: <20261203002451.517879-1-koralilgun@gmail.com> <20261203002451.517879-3-koralilgun@gmail.com> <179634406290.3146.7449604759040986420@kernel.org>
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

On Fri, Dec 04, 2026 at 12:27:42AM +0000, netdev-bot+sashiko@kernel.org wrote:
> Could the drops toward software-only ports be avoided by not counting
> src_hwdom 0 as a match in nbp_switchdev_allowed_egress()? For example, the
> check could require cb->src_hwdom != 0 before it refuses the port.

That would break four drivers. They set offload_fwd_mark on frames
from ports that never get a hwdom. adin1110, icssm and qtnfmac do not call
switchdev_bridge_port_offload(), and icssg passes the bridge device as
brport_dev, so the bridge ignores its call. For these drivers, the
match of src_hwdom 0 with hwdom 0 is what stops the software copy of a
frame that the hardware already forwarded. Without it, the bridge
sends a duplicate.

The LAG leave window lasts one RTNL operation, and the changelog
describes it. v3 keeps the check as it is.

Claude Code (Anthropic) drafted this reply under my direction, and I
reviewed it.
