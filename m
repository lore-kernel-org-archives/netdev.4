Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796804290;
	b=IPh/e7J1po2Sz0OT9APBYd/pb+NC2pb4T/BL1ZcjuM+ZFmK66cOmuU4gGwn+w6cEoK4F
	 /d4KguD6WaSGa4odq9x2FBUZKVf06OLgnvdTG9Doj6gL4J0dxdwny9eZVPyyba3yE6e0V
	 uZZgmlVGT7W7nNG3srT5IaOhdn33opco9nC4S5uFnbfEum55uouXgcwTHpFNnCZLNAn58
	 QcqUxeCtyX5PBUSz5rgZp+8RpXpRYv2MlpHKbk+9kRK85bsvqEoG9SWNKJf+xnDCXLpCY
	 C/Oc/No2UbqkhyXT1NNnzd/qXJMvUdEojIZM29ddvH/nHeZets4O5yM6xkjtp0ipPyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796804290;
	h=DMARC-Filter:Received:DKIM-Signature:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=+o818iwVzGw9bxNz2GkO8BEkBPg9sFQQt01u2bdqzr4=;
	b=mL+a2DDUZx6OUf82FuhbDWIoe2th2A8igKu33cem1w+0CMuQ7+S4fEnolFMj9rJ6f5h/
	 ohjqbV4bDpCP8E1zewTQJT07vTJhGeuxj0mWlN0SzWecNHTYIG41w29j48DeG+vfNPo8G
	 Ic0l/5AZY+W02drXegkfJsNr7W++3OOyjDPr5jrnJtRI0HF8pjV/KQzundvhRYdT4cUQB
	 iRgJA010V2FjvHEQr4/o4DYsAro5Ljh4fLJsGDHuxmNyVVqN3cb98oPm4bCrxnRbMkCDx
	 1y1z4ZWm/KthpCyD5BC0NxYqNaxKsR/8qkA6wrjTeK6Jw4uDB1xhgDPykD1AvhRbFhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=canonical.com;
	spf=pass smtp.mailfrom=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=QZE3iRzd;
	arc=none smtp.remote-ip=185.125.188.123
Received: from smtp-relay-internal-1.canonical.com (smtp-relay-internal-1.canonical.com [185.125.188.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A298606A32D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 08:18:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A298606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=canonical.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=canonical.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=QZE3iRzd
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id BD3193F85D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 08:18:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
	s=20251003; t=1796804287;
	bh=+o818iwVzGw9bxNz2GkO8BEkBPg9sFQQt01u2bdqzr4=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:In-Reply-To;
	b=QZE3iRzdPB3K8DI6KMSsT/nuviPMu8CMhqN17HrGvQKhPTZ4gvdJy8z+2qNJA8RIT
	 QXYCgzDBzHwuKq4gRSxvIgdzx199R6SX/rR4Ol2pgyZRtNmvIe8UaK83EELzkWhHyp
	 967ZU1vZDNyZ2FGEIySfgO4zXrnVj+kyHdwuUvp6xXgRcdilXbziu67AJUoX+OXIK/
	 XjtVUqk6IaN/13Q+tNaE38bECEYwnoBsyee6jFqUxECPm3Mp40Ll4ezXKLFvPqB/rB
	 5fe1febxPc72myoXrbPutHMGuxtFq7EOtu8wqFmVHpJ/wDtut8LEZJT24C43YwMHvM
	 ODccWGMmCqrd4hU/jHABEIu3el7skbKsjV/FWaPxuiXbI3g6e3LNYCgm9qSiWkcIlW
	 jR1omEk1NQu5gi0FBr2TgtGiKt4tkPAB5DD2mlmXZV4eIXTrB2PAkiWBgpdosHJUC1
	 6vj88h8A7fP9dkieOqQjbdM0lxiD5fISHGVt7TOMWgD4szqkLzJiomQtAaqR5Jjguf
	 +zyI4aZ4kt326tfSrU7mze5lMpXLNdFSbNJbjRcQNtSopnWRI3MczPcB2Tb9xt1cBV
	 BINUcHt1SgWwvCSXIUzmuEGG2qnkSinsm8SdeJmaHWXjnuZ/uWOdiIoHNm+zVahin7
	 DO4WgGOld9H4qPYdgauj7N2E=
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b539474efdso172786a91.3
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 00:18:07 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796804286; x=1797409086;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+o818iwVzGw9bxNz2GkO8BEkBPg9sFQQt01u2bdqzr4=;
        b=ilCxIfXeJ5zEwPVJr6WE46I2p7qjG9GVOlMyZ2iseiuSo3Lj4YQgX571lrjzM+ZiWT
         Q3bXU60xobOYxFSlVOfdTX2aw8KqFOLgYS5HLmTebi9CnyKmdsObJH6O0f1FPAnSjBJt
         IYjuHW5QMNmKTePtyk1ukAdkBhmsW1jCmv+cAUYAEbOMyEyuofzU0qraWXFp8ji+R5Qd
         LtwJnElMERQfQ8ZcqguUsLEqPavlOSnU6Ul41pfVW2w4nEKxL1dhpXOOW36e02nKddx7
         iJM2Faewym5WEHS2neDaE7pryfgVWRB3+GrwPMAXUhAbiE30oGdKJoa4xZYXcB4EqWdx
         LvKg==
X-Forwarded-Encrypted: i=1; AL+hErGxdvL8Aoq9T7FBfqu1brYBXdP9WyXvKfuzEzP4DciI6ApZhaZgOpjQXuNxEsrewOlZ0xlH8ys=@vger.kernel.org
X-Gm-Message-State: AB4q+uH8NnsVJHCKdV8MCUCI7oFv/MBVS4AjDpbsHG01NMUU09rBGUKv
	91myrRJV9tL4hAyxFD4EfUE2cwPxBhCYnOpmyO3ey7APVwsE0l0sujM29zDelXxzHs1AexyyDjQ
	xkS4MN3GwMNRGfk3OnWVKylaaYshiZEoBD9BbBrhlM4SEbYn9XaCuXDYjZTwYR55xewVk7ITFig
	==
X-Gm-Gg: AZFdTZfmweNHVl6UPVQjyg5T8M4P8KxYOU+AuprKngxY+C6emTj78hu9dNI/JD4W4Pq
	6hiF2Yhql9qhK0mjTIvkXyUyhwxpg09+mzh41gn2yW8PkZ524KGzHcWufp8qBJg1Ofru7ZWoISh
	AVn7nWUTeiLZ0WpY6X/4MgumuUgfEanx5/xL/k/ETGPMd3nWXBIF9Y94w0IcvLN9DLKIoebl0R4
	vn0WkSclPyPcxRTsCuF2kalQ0WpFeq9fwIm6v/upol646FZ5mLFQBh2AoVwY4MQ4noaUSFqdkOP
	XEpgNhD5LzTumyW0WW3D6XdjOudv4bR5kZfp3AS1H4NzQTmjLIzS6sa9OY6CnP15wZo8f/vE6be
	hqcYr1/8/KfbyHSM6SIXiWQVnHsXiGfyX0vQnujyK4En5wyVT5t3egvVSD7pH6uier19Yr2CHXu
	vikfg97GE74RvmlzGwkvrG/AX/gUUGpfDS0LLpHS4Cz7V3pb240tJ/8rgf9MrttqgxZ0PB2TZIV
	rQgWkJz3dhU+laYNFqbY0K+4bXs2LlEEfByZVLbeJ5EbQesKjoI+QXTcdz2ZwVrfjY8flYTGlk=
X-Received: by 2002:a17:90b:1dcf:b0:3b3:bcc2:490 with SMTP id 98e67ed59e1d1-3b87f8e4a55mr1236711a91.1.1796804286254;
        Wed, 09 Dec 2026 00:18:06 -0800 (PST)
X-Received: by 2002:a17:90b:1dcf:b0:3b3:bcc2:490 with SMTP id 98e67ed59e1d1-3b87f8e4a55mr1236680a91.1.1796804285952;
        Wed, 09 Dec 2026 00:18:05 -0800 (PST)
Received: from localhost (2001-b011-2008-63d2-a828-5e5d-46ef-345b.dynamic-ip6.hinet.net. [2001:b011:2008:63d2:a828:5e5d:46ef:345b])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b87167ffc9sm1136614a91.1.2026.12.09.00.18.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 00:18:05 -0800 (PST)
Date: Wed, 9 Dec 2026 16:18:03 +0800
From: ChunAn Wu <an.wu@canonical.com>
To: "Ruinskiy, Dima" <dima.ruinskiy@intel.com>
Cc: pmenzel@molgen.mpg.de, anthony.l.nguyen@intel.com,
	przemyslaw.kitszel@intel.com, andrew+netdev@lunn.ch,
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
	pabeni@redhat.com, intel-wired-lan@lists.osuosl.org,
	netdev@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH iwl-net v2] e1000e: add Dell Pro 14 systems to disable K1
 list
Message-ID: <axkOu5fb0pSnve7K@an-XPS-15-9520>
References: <20261209011831.445883-1-an.wu@canonical.com>
 <772a18fb-ba5f-4929-bf30-29f1d15218bb@intel.com>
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
Content-Disposition: inline
In-Reply-To: <772a18fb-ba5f-4929-bf30-29f1d15218bb@intel.com>

On Wed, Dec 09, 2026 at 09:50:32AM +0200, Ruinskiy, Dima wrote:
> On 09/12/2026 3:18, ChunAn Wu wrote:
> > On the Dell Pro 5 14 P514270 (Nova Lake, I219-LM [8086:57b9], BIOS
> > 0.1.23, kernel 7.3.0-9004-oem), the onboard Ethernet port does not get
> > an IPv4 address by DHCP when the cable is plugged in after the system
> > has booted. With the cable connected before boot, the port works. The
> > vendor reports this on every attempt.
> 
> Nova Lake issue was traced to wrong settings and should be taken care of
> through this 2-patch series (without needing to disable K1 completely):
> https://patchwork.ozlabs.org/project/intel-wired-lan/list/?series=535519
> 
> Could you verify whether the patch series resolves the issue on your system?
> 
> Thanks!
> --Dima
Hi Dima
    I will give it a try and get back to you ASAP.
Really appreciate.

BR
    An
