Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798906556;
	b=NMVIIhbZCzERT+SMKrRWHUJDS6rxbLvpdD66j2shew3fkR5AyQFT26D1gJLMcYB40ZLI
	 00yH95iZqcvARFbVVPQfLOYRIOdBAB7BXjCTiDZrU56rC4BtgQhJ659uvTMMsCFHyszX1
	 1HuL4DsBv3fxPz/bxUVnaCSQHBs1HDyQMiaVtiQtBms5X2MohmO4HnJ39WO1PNuikioNv
	 R9PYKYZnv2tS1TchpJxUebdCzyfsj3a7B9hPVbpp5fvL11A0hQUHHo6zwDRyvkenz0LqX
	 GJkwStKI9aGlyshamisDPRp72q5yVw9IBF3vablPAE87g0wMvrLVEQllt4hNlYnqGJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798906556;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=BgCmkyQnOb5BUfZHeUkCgUIgmumPZvk8wKimym/rHFo=;
	b=KLEY1uR/Cp5eWU4UeuzMFeWWmuxKNsqXDo0nvItHVlqqq7W0Uop97Scni91+79LOFR3J
	 1UNtcttPvs+YdEvFVfNHzGVnsUYhmaNAynd1in/QySXH8lFYl27s5DrlNB9tmGjyCXiC+
	 y+1+DNC/KEHwRKEjT6Mx73pXtkqmIXfxjz2Z8yabvgOhg4FDYEgdfrJkRWElhcglEjzJe
	 AXks2K3kxRRxnc3p2wGiqOkrYQhMVVZU3XReJleRAP2HfSs+lFTE/NyHaDpu77d/jQWjj
	 /0Zt1BlSW4DcBIVx0fLJy3Smw6c4+Hb78nUDdZZQVeaUOYh1VsoEXtkZCFvuUj4/Awg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=qaRLlvD4;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14B7F606A31F
	for <netdev@vger.kernel.org>; Sat,  2 Jan 2027 16:15:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14B7F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=qaRLlvD4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version:
	Content-Type; bh=BgCmkyQnOb5BUfZHeUkCgUIgmumPZvk8wKimym/rHFo=;
	b=qaRLlvD4tZWFjwEx2amGi8ev7KGRATmBz/rtfj21rY272KY8lShc5CClGFbp+C
	+1ld5bkehZlbY4tNtRZz23pxsr65lh5f9Dj0GxoeMWxfTCOg2yOh/BDhJCAJ0NAa
	XI5M9XL6sCell6gbfpHKMXLZ8sfbshx9GFcrNiiB3zwus=
Received: from shaos.localdomain (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wD31yyLIjlrgjbPSw--.38385S2;
	Sun, 03 Jan 2027 00:15:08 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: netdev-bot+sinfo@kernel.org
Cc: willemb@google.com,
	anthony.l.nguyen@intel.com,
	przemyslaw.kitszel@intel.com,
	jacob.e.keller@intel.com,
	intel-wired-lan@lists.osuosl.org,
	netdev@vger.kernel.org
Subject: Re: [PATCH net] i40e: map RDMA vector zero to its head register
Date: Sat,  2 Jan 2027 16:15:07 +0000
Message-Id: <20261231052805.fc64152730264c86@163.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <179819700816.3287.7345435598390798969@kernel.org>
References: <20261225110719.158631-1-shawnq1@163.com> <179819700816.3287.7345435598390798969@kernel.org> <willemb.21da9774c9810@google.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD31yyLIjlrgjbPSw--.38385S2
X-Coremail-Antispam: 1Uf129KBjvdXoW7Jr4DArW7Gr4xWFy3ZFy8Grg_yoW3Grc_ua
	y0gFsFq3Z8XF47Ga4jyF4q9rW8u3yj9rn3CrWrWw1fWry3XF4DXFZ3Ar1Svr18Ga90yF95
	urZa9343twsFkjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IUjl1vDUUUUU==
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC0AzU4ms5Ioxm1gAA3m

Rechecking the proposed fix exposed a correctness error: the helper returns an
MMIO register address, but one call passes that value to
I40E_VPINT_CEQCTL(), which expects a CEQ index. The VF-supplied ceq_idx is also
not bounded to the VF's CEQ range and can independently select another VF's
registers. In addition, the current in-tree i40e client does not provide the
vf_capable() callback needed to set I40E_VF_STATE_RDMAENA, so I have not
established a current in-tree path to the handler; the path was reachable with
the older i40iw client.

The posted patch is incorrect and incomplete. Please do not apply it; I
withdraw it rather than reposting only to add the discovery details or
Signed-off-by trailer.

Thanks,
Shawn

