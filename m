Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.122
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796259587;
	b=r01wHOGkjyMEMJBehk7CA3P/kvrBJrQ9ep7+08nw81vCSUrFjyxd4La1D+szNokvl9TI
	 PahC1GSHYzeubL2DOIKvHxOVMZIOPcb9LCUi/8USYDysQL2vuseNdhghav9cRyc5p7Tf1
	 8GqFXSnmyD4+YcXcfgBatNijjlJewQj8OiYXlXdWQ1+pQRJ/YCjsF5uZeiDAzYkwXkZh9
	 3xmxTUimUPIjPnSY5zBOvpxtPl0tLoYU/vQ9PSIbLgjOmx46CtFA7NmxgmyJ8qtTeb7ya
	 uMCVb0+VyfSbLsI3cbuA6qV5+A0U0UEPQpbacJfoEwlcybaT+TaZv446ueGVGAD0lgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796259587;
	h=DMARC-Filter:Received:DKIM-Signature:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=m/e26fRWVThkgunJkoYZ9IiibntQlXcBEAvJAa4pVbU=;
	b=ebSCF0C+YRCaHiRMEJlo8hPrKP1kAI/HEkBRfKnukmjjuUN65J1Ee5Vl/AICqs/D+fVy
	 GrKME5y12bYCm7PPsJwV51peopM/TuB94O5KoX1bJTl6fz0iiC8/LQK2o5oU+2c0HL/r6
	 +HMtwI14FM1jpM5PtNTITnPe+JexGiYCSww+yfWDFediQbxLNvsWDuSmsC0SGcLIWb7W+
	 orxjLwQPGu01iCLmdmI9XeYAZ167QXPaBdjYkMGju5wkGnQgNUTcpSH9WEN0VT2FuSZvJ
	 BP2blXL+n1kryVVtPWJsI3ByxQIJTlfiv7Du/IpSgj8LrL8zXGPyUFTD+h+as3npkGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=canonical.com;
	spf=pass smtp.mailfrom=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=Rcu9fify;
	arc=none smtp.remote-ip=185.125.188.122
Received: from smtp-relay-internal-0.canonical.com (smtp-relay-internal-0.canonical.com [185.125.188.122])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82F8E606A322
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 00:59:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82F8E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=canonical.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=canonical.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key, unprotected) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=Rcu9fify
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id BAE7D3F1BF
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 00:59:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
	s=20251003; t=1796259584;
	bh=m/e26fRWVThkgunJkoYZ9IiibntQlXcBEAvJAa4pVbU=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:In-Reply-To;
	b=Rcu9fifyJ5UeLQFZlxqpWiJPEcq6rLzWcK4l6QAkv9qg/51BZIKOeKHDVZH7kDbQE
	 Qg0jwHhGEjT6juCyuhEFBS/u+SGzsxegRN0eHr5d4b5IC9i9AMp3nKRh6Jy0Q+sp0Q
	 43uuJcy/wREo6IGaBJO6Mz07QG5QYtl4WElwZTNj5IB3jPcHx7lNJWyo13F2W0Hn49
	 f3BguIb8lZ4nRSm719XB4rctZ2RGG767v4P7TJ9fFPmXs5V5t1cJoa/mtB9979zfDg
	 aONAEuyHpk8p8TuI16cl+mrs+dPMhcZYLT/phlJeC/+SCzin1WrifziM/AxtCRwNWC
	 UDj2/GU0+c422fYCLd5xkSpqXGU+062ycp1JN4oFKeYgzlFKozdMzzcrGsF7ew4Tg2
	 ktmX4ZVkiicqq4OmEYw58o6UTl9CZ3ozzCPW9JkLq4nZVJ6MH5jY2QbyBIijbew0Iu
	 nqE5+QxhJeqTtsf6GQsH8QAf2V49vRLFwY2Sol2UISLj9p1GRaoHB+ACKuU9buvtqT
	 0pk1l0ZFnajsoAGvdQFN02w9p6G+YgJn4DSIR3ozKnJtjSRJDVkA1EY3L1X/WkPmHG
	 y5sLnpMFs9b8Lkn4SI1xej+gTbAlX5CQtpGF95jr65+BmXHjwoQG9zdJmoE8OzZ2vw
	 fDsMZ4jG5Qpm3uJ+LZ3Bg/BM=
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f10350f23bso5006205ad.1
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 16:59:44 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796259583; x=1796864383;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=m/e26fRWVThkgunJkoYZ9IiibntQlXcBEAvJAa4pVbU=;
        b=pQbe6hrsqdDGrQD3X+TfZfUxiV2ahvtD4vb/6afnQdlOK+t2E6Mru8NuYdUFcTr4mU
         Rbt/SsQ1vXmJIZFV9zXejbBbJ+96N1eFlNg3fwth5JjCSOJ30K6OJvEtKExlLBQVqy19
         CwaCNz/1qyX0NUcKS9FVE87thLAMg38SGEbQfsaHV/JypdNgp4GbpivpdzBsMveY22zB
         EYTkvNpTWlHOAz7uzI6skKpuc2ZzJD/M40dEN3qr9uEAypYIsBzBo74zLyWqFDKqo2Hv
         t4DetXX/ud8BPFkr6NNVcos8vPYCjJwEqxwAyLy7lWeq1FGiBDPlKmliAFfFmUn2cJA6
         AIig==
X-Forwarded-Encrypted: i=1; AL+hErEdKvVpGC84sCjhK2frW7zpvXzsx3Qot2Gxgx65K/RiAImlucjiuxcpDfSn1qmQlN28Ql1fvwY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+zmW8eGCAewl7CRwa8T3JVTYAlMzo51h+WNMdqBHLjOQZW6BV+
	vnlsCCk1Gn3pFiKA6m/eV7tdvpouGg/BznFdwhezZLe87+RR0N6UA5HBMDqwmnlXEG2i+8Ic8k5
	rHooT48LEVF8ZwymNhrB5mkEDYmSyN4NftDew6UhPwCdoA9aOz0Th92QD4+dX0lpC1gMnOGVzvg
	==
X-Gm-Gg: AZFdTZf8lsXLx1LdfWqYXjfobZlLxPwP2+XY8nsFGnkWgsW7ExsMDlA87sfZBAx0+1x
	Ou2Dhl0LcKSeqH1gNAATHufVpPfdi0tLTLoPfQdrZTqo4cl8ngh/oyy+QyeZJ/Xcn0oK7SrPqbg
	IdGQvwAPN8H09PENpLMCx64aC6iBvdkP8Ym0kEG0zEpeAsNdJST6QqlNEDoB9zJhgKm93GE9Zy3
	U0KDNrjYXjxSRtul0HspRzStS/EmgZh4Hyb+Q/DR+epEngpAuy597z6cqKOnwIlPqRIAqIT602q
	Wbnx9WDI812pu8XZAMOMBj3f4Mzf3qu6nFI4VuJ12QopbUiHWo20EGOcmoYYkFANurNzMqw3H1L
	ozk57JKBc4vToVcCi0leSLO+WNcwhMmkF6VxPPlFP+/DVvoUdVRGBwXyxb/4r1q6DrlMSi4hgdG
	GJmx1ybiIpS91vb8KAFaSdXcspNiTvseQX3hHRk9MQHIBHpdlwDlykCVMTgUH3FibYD4i/R6NSD
	i9KX1LuYIJzsPPVdEyDLQo+jtqs5EhJW4eW0dekRAmccwq8B51IfOco9YxNhI8cL5DanuxJXQ==
X-Received: by 2002:a17:902:db04:b0:2f0:3cbf:743d with SMTP id d9443c01a7336-2f19ae679c3mr2186385ad.4.1796259583140;
        Wed, 02 Dec 2026 16:59:43 -0800 (PST)
X-Received: by 2002:a17:902:db04:b0:2f0:3cbf:743d with SMTP id d9443c01a7336-2f19ae679c3mr2186135ad.4.1796259582731;
        Wed, 02 Dec 2026 16:59:42 -0800 (PST)
Received: from localhost (2001-b011-2008-63d2-26db-0706-262b-dd03.dynamic-ip6.hinet.net. [2001:b011:2008:63d2:26db:706:262b:dd03])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f17040cc30sm29953605ad.16.2026.12.02.16.59.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 16:59:42 -0800 (PST)
Date: Thu, 3 Dec 2026 08:59:40 +0800
From: ChunAn Wu <an.wu@canonical.com>
To: Paul Menzel <pmenzel@molgen.mpg.de>
Cc: anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
	andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
	kuba@kernel.org, pabeni@redhat.com,
	intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org
Subject: Re: [PATCH] e1000e: add Dell Pro 14 systems to disable K1 list
Message-ID: <axC+/KnB/feaQtDo@an-XPS-15-9520>
References: <20261202021543.119996-1-an.wu@canonical.com>
 <2dbb9aa8-0194-46db-ba48-30beaeda4e4c@molgen.mpg.de>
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
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <2dbb9aa8-0194-46db-ba48-30beaeda4e4c@molgen.mpg.de>

On Wed, Dec 02, 2026 at 05:28:55PM +0100, Paul Menzel wrote:
> Dear ChunAn,
> 
> 
> Thank you for your patch.
> 
> Am 02.12.26 um 03:15 schrieb ChunAn Wu:
> > On Dell Pro 5 14 P514270 (Nova Lake, I219-LM [8086:57b9]) the link
> 
> Please mention the firmware version.
> 
> > comes up normally when the cable is connected before boot, but when the
> > cable is plugged in after the system has booted, link-up is first
> > reported as "1000 Mbps Half Duplex", the link drops immediately and
> > comes back as "1000 Mbps Full Duplex", and the port does not get an IP
> > address by DHCP.
> 
> Above is the problem description. But nothing says, what is done. Please
> mention K1, and why it fixes things – Canonical and Dell have some kind of
> partnership I believe –, if Dell plans on fixing this.
> 
> Lastly, please list the devices, and please also mention how much power
> consumption increases.
> 
Hi Paul
    Thank you for your review. I will update the description
and how much power consumption increases once I get the data.

BR
    An
