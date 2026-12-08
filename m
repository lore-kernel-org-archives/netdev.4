Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796701243;
	b=DoQDe7sSPJA+e94i58CrfD9tucFDCkr9aEJtKOZtnmNJQpsI4z4MKEKGHNk/SJAhHG2H
	 UPeH5HM5zvBaG0jrULM3xymUWJ3DHadxa0F9HIDs+VUczyjKHOe8vY+ES8zNV9FI6/Jpf
	 h+rT8xi03CayBdAjJ2EIhZ6T2mR7GCShObXU+hMAhfpV1i6wIkRtbA5q+3oqnAOHmmDWD
	 ej1qyd6YaFd63nPmtDRqK1MKbDnQl9RDFb/+HDRyZIc6SwTcyTRb8N710RYs6YuJJwi2w
	 1hoM2QxcQiLB0brgYR4V2RhNqRccMANR9D5f03K1/6k0lDHKYW0JaXPaGRHcoBqc4rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701243;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:Content-Type:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YmSLW2+iSbYfjPcb34TGCDZc5DlzCGJaugQKB/iyjMU=;
	b=VFNSc3inTyERTzwA67A4WgUj2lKoUKdfw+Nn1OZLjtDEXW04a8OFI9W+8GGCSuF4HXIH
	 Ztv9hn4IfzcAMKlUhv1zukygJ/hSb4KAL7tT2eWLUPuaHhPREq7YclMtlOYd+QJ9pE4p2
	 RqxmGxa5j4qjJ5r3Ti5LCpE6K+gs8jLKK3hJ/1M/zuKsdPjcQ93lRgGgR9aIZC3BlMyZD
	 CMs6pZtf/hxV7+exj+V8JSTxySkm62DJAbZsYk+PEguKBGS4wBSROI6UX04FjC7gttRHx
	 qsMXDSAdqBboO9quRrjxZ0KXfj+cZiFAxaOovQlVoH5yyvKFshjASKJCCAj/ENCTKZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TTneUBxA;
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C70CF606A330
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 03:40:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C70CF606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TTneUBxA
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6b8815693e2so4574065a12.0
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 19:40:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796701241; x=1797306041; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YmSLW2+iSbYfjPcb34TGCDZc5DlzCGJaugQKB/iyjMU=;
        b=TTneUBxAVfUpHfNDgstW473FLiE84ZjzHn8Bew4noJxzw659PQ0siaa6rNQWZy9yAj
         LMh3M95EKsEcK4mbC0y90XDbbipMD5f5J8mlKA8sQWL5aGxX+s5bPffXJqOJPwbj96gQ
         IcTjaw3nNEXp5v/gQfgLHbZPJq1tjmHuwO+GMbeF8v9zQFoF8vLiVd60ccg2Pwp+5hk/
         ZIkCLrYyxnUtbMXUWdTHU8jwdSZl5pmZAWa6f3rnKjPIlYSVMPYd2dE7CWCvatboe9wQ
         mrARXbBbq/vf2RKYlFn0XniD12brzdkOK0MxmtHybI7wKxlq7QQJfHl26ZEdV8mmWsxY
         BRcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701241; x=1797306041;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YmSLW2+iSbYfjPcb34TGCDZc5DlzCGJaugQKB/iyjMU=;
        b=wjLm3aFQAGIjizzDkvZinHmklr8bNeY3GNEhmybUBe+04oO7OFBjr0/0t7+u8FGHwZ
         N532ctleBrnaXu4FAE/r4eSxIxjQ+q8HII7Vd/NPYp6CBIrqzQUUmp5w8jf6l6/2lshM
         PL7sJ/l6YTmfLLIBdYFeSzZEzb2OJQnA/OVKAbzumSGrPIObjuhsgXf9n/okjy+j6CHW
         3LnKNY+AfqY+h8iSWOyM1l7VHBERk897oi7YRp+3uPDGIvWg8eIuNunHF+9t5zpnisQB
         wvRIlPXsTIokFMK11wPNujlNwiDyk54U+KzRRq9DXde+kV5TPjcRKkOz0jb7+RB0Ha8Q
         eBzA==
X-Gm-Message-State: AB4q+uGEy21Bwtd9fetOn9RVmxjyjgrEtTc/AoglOMICn9Px/zITP+zu
	OfOtXMigoeTDNJ4OTIXDhgv5n8nUEwlaJtPg9mGc0dt13s/Uqzh46KlO
X-Gm-Gg: AZFdTZfhDhtFRXBTxHZSy/PoHs1ruE7kDIRBVvc4A6ZKhYdaoYIcDoZl4esP8+R2O0g
	DNODZeXhpo7XH42Z3EMFtKLv5OhSEaldrJQJsOFNvz6pjBFSx05XtZHaT/15KPHFt/rs1reGkX4
	WR4NSBgNhkYvxasXB9k8SCocfD+8myfr3bF5r6AmkhqbTvy/WjSK9erdvfUnZlk4waGLtRwmJ9C
	pOpa8aZyffWHBwUNOLbXwONvNi7NxxsIPvUDWHa6XDB0uDHJHs0oeQBJ7F5AX9MK/4bcMJKJW0F
	67nRU8uKXwodjexeLGFQZxfy4i7RtHfz6SYqdh/OenS78wNplw4Mgp7vYETpf9GlmhoY33+2Axt
	XjP3QHhEeezgBnTstRvkHnQZ8+sRpet7BN7U+lpBBiAsIAiGUh/zNrdwyp3AZ1pB/adhQe1PP/O
	LUNKm2SZnTOstDrLSGEqdCyiMTFzYx2Zkm0gdUPmNBoNp7ctCzbW+25jmQoDl8rNuDTs/DbwH+h
	Dgq5GnfD6QavDu04BN0f6l3+W83TTjGgs/BckLoFcSWWNO26IZf22a5pWknY7Al/uJbTkeNP77/
	uqgUa35imEzgX90cZsXDEaOCwbhd1+NDswCSuRT6ciVnTpmDwIMHTvvccRr8ZgWe5rj4+u7QBw=
	=
X-Received: by 2002:a05:6402:c9e3:b0:6ba:1347:5cd with SMTP id 4fb4d7f45d1cf-6bcc04e445dmr6442875a12.2.1796701241194;
        Mon, 07 Dec 2026 19:40:41 -0800 (PST)
Received: from dau-home-pc.. ([95.139.238.191])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bd749898e2sm45452a12.8.2026.12.07.19.40.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:40:39 -0800 (PST)
From: Anton Danilov <littlesmilingcloud@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	davem@davemloft.net,
	horms@kernel.org,
	dsahern@kernel.org,
	willemb@google.com,
	idosch@nvidia.com,
	fw@strlen.de,
	u9012063@gmail.com,
	mvohra@vmware.com,
	matthias.may@westermo.com,
	mazin@getstate.dev,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v8 3/5] ip6_gre: classify the inner packet once on transmit
Date: Tue,  8 Dec 2026 06:40:08 +0300
Message-ID: <20261208034018.216108-3-littlesmilingcloud@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <179630154116.3146.4207161011188835860@kernel.org>
References: <20261202123613.1708463-4-littlesmilingcloud@gmail.com> <179630154116.3146.4207161011188835860@kernel.org>
Content-Type: text/plain; charset="utf-8"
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

I kept the patches separate in v9. Patch 3 fixes the length check
and passes the inner protocol to ip6_tnl_xmit(), which then inherits
the hop limit without walking VLAN tags after encapsulation.

You're right about the intermediate state: patch 3 still leaves the
native ip6erspan dispatch, truncation checks, ICMP error family, and
the shared MTU floor based on skb->protocol. Patch 4 switches those
decisions to payload_protocol. I narrowed the helper comment to its
header guarantees and explained this split in the v9 commit messages.

Thanks,
Anton
