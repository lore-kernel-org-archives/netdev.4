Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797464950;
	b=BT3eQCTlpdJp1d4WZPGV+kx8DGDfD3Hkl5Kg36PwxDVjFww0v1jMs+Bwhg1q6z/zxUJV
	 1eC8yxw0CDLZp4JSHSOZ47YV4kj98eygXvi94Z1tMK8MjoSpueEuYrBdxoyRSV8C8di+p
	 YbaOHMqjZ+c4ee7/nR0OkUBMsCaJMtUpOme6vBZ3jQDp4EsEii+APb6OoGQfx2GwCVGIs
	 G1bwmQ7cVg66iiPmBXWSbH3AH2jNtDRA/EQE0qjM4IAcnnIM41jxfypMFJ6RYKImpW7rF
	 fl/0MVcLYXtFVmyJERqSakHXaMIn9zB3w8Fv2sfYigIBvVjpGHPHxywrIgAxSgMGoJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797464950;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lm/sWiO0sUx5LdGSFMdkPmodjJQe5tCRQjnKp1ZgNEM=;
	b=HK27hJg5zFdDv0X9LO6ON5h8RVnnMh/p9jvfycMQdOye112IfqZVtE6btWCXcTK6dqCX
	 caIfF/l5YqsEF66bwY2gKQqyePZHg32/LtDoab4rngBYio66BOIU7kuYFV8Iv/PXkkKb5
	 4Ehg3yjZDb7dZfAjQ4a9a2HIG0eSh+E+k/HC2urVRFU2b2SGOYcv1TdNBYL4icdqdmwH/
	 ayReRvhOIaskFH3F5AOp4j/+IfNFjR2QVoLInaKLCdYiv2DZuMx+hSM0hNDyYYTU1CbZe
	 6NgOEHCSENoJMvvACao9xwQtWknWa/B+7xV+e4EtiVBeKW9JCUjwbdrwp0hQoeboSDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IQK9fjTK;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E09B5606A31D
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 23:49:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E09B5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IQK9fjTK
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b962fcc344so56338a91.1
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 15:49:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797464949; x=1798069749; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lm/sWiO0sUx5LdGSFMdkPmodjJQe5tCRQjnKp1ZgNEM=;
        b=IQK9fjTKt9HQSRbSgHdPTEWUPaTHeeDG0iBelbsRov2l/Ke1Pl80mxHshnyj0H7spl
         YkMpmIbhIqH05QCayQDN5V47xGSECuWH6gnRZiTicHUP8xsXwWzMJ5PrfUKLOCcxXXpd
         sVeHxXMbDl8641L6HrRj0CSW5r1iyVnLC1ruSZCLFXTGJtcBmk182drn6X/dyOKMpXlr
         O4SfmMF5VLetUY4QVaqxy3Dii8KrqnlwepOD6OWdm2kMT8OGaUEEqWpg+snYAJ+L4bnw
         LcJ2ONkpFsHM3AWqtlk+nTfWfjo7GB4fVbWVNpEvQ9jK4xIpSJYNfB5KG4QorEgUx3yo
         +ohQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797464949; x=1798069749;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lm/sWiO0sUx5LdGSFMdkPmodjJQe5tCRQjnKp1ZgNEM=;
        b=FUakTabrQ0NXlVvFveiehAHz/xHOiKLzQdlujtxZJOyNezvMiMAtv6RRBQBKEvnbLN
         iTGxsGh83b8c+OsU/UjGRhOvlc1HbMYa0giMK4pSsq+LwVdOINE9SLyplFVNHi4bQJO7
         CJ/0dx1J1iZ5KGalZBNbMRYMqnyyZXd6aopkvCWc0gt5O7PW0R6eYYQgGSm44YSWjhwe
         +7F4Eu0I1WjAhaX4eIUHC6egfiT081vfMrdQs127EScKbyChcT6eQ9JQApIwOQ8Qntr8
         dp2JlVC62xpdZhokOngFCANOM7LSjmk4btNKcnzcY/++UZuALBhuyOwZ1cuJ/yt8+1Wv
         JAjA==
X-Forwarded-Encrypted: i=1; AL+hErFfkuV64UJFNuUauueLlzC+udNSPEq9f4LDHgAEj3omkhuUlTgrjuSagZ55nHuvINtAvC5rcBA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHNaA2BtPs8yZRDu2y//NJJQgKSPjK70aUc2XsyJGdyOlI2OQdv
	BP4umSHH4E9Ev0Qw0rYCdWrRJHU7Id5y6dqxMDUHHdeoJKsmN/qozXGw
X-Gm-Gg: AZFdTZcBIZX7gVxRoRIzVy84ghoiHKETHTC3NKKrKqVvZA+3ejfk7tfop+U2zwu5GL4
	FuNvWJvbctpw0zUEselo1qBSPNYGziOeGvJcKjHD3fugtQsnn+4qWo+gYOXajyo4CrY+gAdrbRm
	c5x/KTyZf1Tq/+Fp9dE3eexaxiEKzu+UaBIUZrZlZMNgOSprSWQsrics9EgcnhiSYLQkmPPZs0t
	SGy2kEaKyBpy+2SLKpKwOCMfTgN6Z6mm6hc7nGDmPmlNaSIhYOqd3jGVTiuwXp5RaSFICDUQD1X
	MiE5iDBDri7nta/X8Np1KkwonkjtzgFYkdZ50uAWEcDPv2ny9Sg7X1pWwy2qOb2i3gnv/8PGkvE
	dm3T1dy2vI7DDw1OV0HHHcbkWUe2DhsVF2QykwEwmqdj58ERCVsU1VJ0ZmKpOSas+SFbHEwyrRK
	aUk9N4VrZRzZs4kOTpLUdKIZAxzniscYxfxLU4pUVuSWqwk7aXY9IahntHBEBROtPz6Zj8fd9uV
	31X4fV3uXq0pC6xVkoymTipxLxXYzH9UqgGUPV3Gzm7qsfWIqxUD2JtFjHepXo4dAGzth9v85Kh
	aVKRmcoAj31Z2bC1mHsBafdJU2RE+cVAt+LQ/DrHpeuQ0x2XRS6uoI+E0JnyTlyQRj4O6wH1Ovw
	g2s3XdUcNuClBxmv52o6qICdhsP+ZIQPiITsPml01TuU/ozb4zIkmH5zQ02FWuICmpKyNIedA1V
	PQcGa/GfB+ggq0nFW34xmZygxdPWu5
X-Received: by 2002:a17:90b:55c7:b0:3b8:b7c8:a857 with SMTP id 98e67ed59e1d1-3b9691fc614mr364792a91.1.1797464949153;
        Wed, 16 Dec 2026 15:49:09 -0800 (PST)
Received: from manbing-B360-AORUS-GAMING-3-WIFI.dynamic.kbronet.com.tw (180-177-201-98.dynamic.kbronet.com.tw. [180.177.201.98])
        by smtp.googlemail.com with ESMTPSA id 98e67ed59e1d1-3b934e34e1asm12857219a91.2.2026.12.16.15.49.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 15:49:08 -0800 (PST)
From: Eren <manbing3@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	dledford@redhat.com,
	edumazet@kernel.org,
	horms@kernel.org,
	jgg@ziepe.ca,
	kuba@kernel.org,
	leon@kernel.org,
	linux-kernel@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	manbing3@gmail.com,
	matanb@mellanox.com,
	netdev@vger.kernel.org,
	pabeni@redhat.com,
	syzbot+d74535df2e7569594384@syzkaller.appspotmail.com
Subject: Re: [PATCH net] net: annotate data-races around dev->flags
Date: Thu, 17 Dec 2026 07:48:54 +0800
Message-Id: <20261216234854.1789976-1-manbing3@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <179743519427.3136.2634335705668958258@kernel.org>
References: <179743519427.3136.2634335705668958258@kernel.org>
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

Sashiko AI review wrote:
> [Severity: High]
> Should netif_is_bond_slave() get the same READ_ONCE()? It still does a
> plain load of the same word:

Yes. netif_is_bond_slave() reads the same word from the same RoCE GID
work, so v2 annotates it as well.

> There is also a plain read of IFF_UP under rcu_read_lock() in
> cma_ib_id_from_event() in drivers/infiniband/core/cma.c:
[...]
> Should this read be annotated as part of this change too?

I'd prefer to keep this net patch to net/core and the netdevice.h
helpers. cma.c is in the RDMA tree and syzbot has not reported that
pair, so I'll send the READ_ONCE() for it separately to linux-rdma.

> [Severity: Medium]
[...]
> Should the bonding writers also be converted to WRITE_ONCE()? If not,
> could the commit message say that only the net/core stores are covered?

v2 keeps the change limited to net/core and says so in the commit
message. It names bond_master_upper_dev_link(), bond_upper_dev_unlink(),
bond_setup_by_slave() and bond_ether_setup() as still using plain
read-modify-writes. I plan to convert those in a separate patch for the
bonding driver.

> Separately, this isn't something introduced by this patch, but
> bond_ether_setup() briefly clears IFF_MASTER on a live bond between
> ether_setup() and the |=.

Agreed. WRITE_ONCE() alone would not hide that intermediate state, so
I left it out of scope here. I'll keep it in mind for the bonding
follow-up.

> [Severity: Low]
> A few statements in the commit message don't match the current tree.

Thanks, all three are fixed in v2. The message now describes the
writer locking in terms of netdev_lock_ops_compat() (RTNL, or dev->lock
for ops-locked devices), refers to netif_set_allmulti(), and states
that only net/core stores are converted.

v2: https://lore.kernel.org/all/20261216232740.1787637-1-manbing3@gmail.com/

Thanks,
Eren

pw-bot: cr
