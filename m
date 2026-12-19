Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797720663;
	b=vTVyL3MvDqjB/tDkSBukCkW18jx7Vtu01BfbkhnKtoPMwo0BeTs85RDlkIQJvRMhy5qe
	 iYnkA+JorJzjojE0a7iyOp3i3VPETgDHiD8a1RYSiMw042PFigUQxLXzJjfpp0EZ3Nmxm
	 BeeqzW+6qRfoPGiOtqdVV/IfUPXESG67lhhEeYhZhUBeGKzaOBI731Q1q4XpadQZLvHVY
	 O04qGHe1pZzXW54ix1J+UNoIDX+02rdIXbdrEl1FQi3fiL5F35bizMI+ljmu3wxS+r8Zb
	 ZBLhe9SrAHKRpQQBgjxCrqNKpUf0eSGauIhuAGi3IrlTG/7IJxiJ0B6QzjVNlB4QHLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797720663;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ZEn27efN938xQizdxb5NRnnYFoXkwOQ0OuoqICTtWKU=;
	b=T9WWp0M6XdNoKj3ZRk6jZObcKmGt//aqoWALY6Youz5yoznjNpxRJRnrm2PThraBICM/
	 uG9CTWsH6wwc1Ivvd6u1+QEQptNMfa0l8QKijw/p+3OiNWIvj2gmT0/3yz0CPnIW+8Gwh
	 2ukXm1LtPs9ozJYYzAYC4GrCyZIjm46Hs/XpNOsKjdTr8KvhfKlmpRtUmWaQbmV7Pn+kh
	 bQKSayq65TtLFJrcrj6Bs+HS/ODED//utGbO61yh8r86XN8vi2/V+UWGX6uRj1KTRLG1e
	 CuMjONBdn3NhZiTsTYsJgKlEDxSFtXQScb78BxmBcpZDayvsAmg8EGIKmhbPbJq/kJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AA+hkV+d;
	arc=none smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68E45606A32F
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 22:51:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68E45606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AA+hkV+d
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-56073bddeb9so3363921cf.0
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 14:51:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797720662; x=1798325462; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:subject:cc:to:from:message-id:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZEn27efN938xQizdxb5NRnnYFoXkwOQ0OuoqICTtWKU=;
        b=AA+hkV+dEB+HI5Dl6hEwq/DrAAn1njp2Nsy0SzLgIxWsHtxevKJCrZzOfP4agXj11y
         xYhpQvXedvCy1ozkKb5DmHW87BiyVogpRpGvU0SCXnh8nFcxzApQkFrnljtE55GeNkr3
         TN5hJOmLk8RBm6xrOR5Dw6yPXnWskTjq3bUTC0IO4KnTrg0Npewi07mDeCXq9qlhNIgc
         KldW/zEDWwr88iNfS/FAV+xMWH+wQU5+PxjqJSRaizQZZMtXAF0HG4p8CyXRcXCIbKwV
         l//XhEsfnk0hVEmuQbX+VofLqOtEIcfyChYw8jxZrVJIGv/qCDUhWTOWVj7eEHt/sLiC
         AJzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797720662; x=1798325462;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:subject:cc:to:from:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZEn27efN938xQizdxb5NRnnYFoXkwOQ0OuoqICTtWKU=;
        b=r2eZ94n5mSDFShuQlqFJqFbP4ySwd+nFrxhbXeScNFSZmAsUqujph+gWSgoX05xhwx
         BmDmQ7gNVu3opkGGbDEGhshuY5xJUm3C1iCAlEZUgObhknlSQ+gACYyHZ549Hl/1TnGw
         H/oLSDOcMYzY5ixW/qzUmS0LI/+97uEYYnfLzmGyBEgPggumTGbwfIYKil0V91EIa570
         FCvEpGF7aoDAxJMwWORmJqbJZ1tOGDTk6A71h9QaoccNc4O2rKGtNm3IP+G2+dtcoDzT
         BzkkhgWsQTFV8fmsreq0VCQL7vRLahJKVyMiMI+Bzpnm/l1EjeOZbdcbdBykEPhf8ff5
         ZvuA==
X-Forwarded-Encrypted: i=1; AL+hErFUXbFrVfYmGNXa4BNxQqFW13+8NHtz/OLZnhXC7UOpEW8IpiVatzuJPnj+pMI11p+XS+GWIkc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFnVvZIbhW9IXf5wK0lQNWE6smeiiefJvet9nVa9KDGdXcJUoOi
	4WYNyQx+mhKdC+nSNluI85Bg8Z6QjMApoqjRFroVXHaZcEn9acNS6sHwlAfDh+605lQ=
X-Gm-Gg: AZFdTZex8iexKHLhxVxR8yFPzZMitFnj2hvJx2mqDTjnIPpp+VEouiT+DAMlhi2ce8x
	RNswquXhOTeRnfpbg6fzd8Dnpp8Oyy5pqemBnHhnw9IM/wNT703mFjAWhSWfG/8+WUDX5h/ValM
	Amltc1eStYM3cwrU4TgvtbPp665QYMzFoAOE9WcK3HrIw71VqOp1zq3cMzyeOE9huB012TEmI4J
	16TClu+Ll5kux3QP+IZZXxTMoh+zhT5uy5uPCfMJxlBv5IxTbWNtyKJoSadWhlENaYyiGSj4kKf
	VsC9t58wBI5xMzENyBWXxR0HCq9aFbEvT5gQGss9rKVjkC4UGxgl6vlnvZKMuvf1as6yVKpvK2a
	a5cBxOHHlueJsejyOoF/rAKk7U+SvH0T++Sea1ioxwKvbQT+qJOY+WcMiUaSHC+BYF369WlXt+M
	9uXBw9FPD2TMjzZpiJfEqpiVhx1ov50k1TEiRlGs3F/8MfQoSLjW+57PCdVoQErbRmxFSSV4kJj
	7FPRVHKkUHY4B784BLQiSto29c9hH7yBOCVF900O4FRkum+31wPJFOkXtmRvVsxY4QWobEyRtlT
	eGrIfGD8TYg+QgW5UksXW34atfWwbyuVWHdGwokijrzW0b8EYMi+fsZ7D7XWEkG1eHzZSk+4Ts4
	hjdGRhDrhwpRQuYA7oH8PQkuAhA==
X-Received: by 2002:a05:622a:4105:b0:536:18c0:ab9c with SMTP id d75a77b69052e-56066a0a5c7mr63474731cf.43.1797720662386;
        Sat, 19 Dec 2026 14:51:02 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606fb3b58fsm16551911cf.11.2026.12.19.14.51.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 14:51:01 -0800 (PST)
Date: Sun, 20 Dec 2026 01:50:58 +0300
Message-ID: <e42c5f06ef55bbbdd5ebd689f7012bb0.ndokutovich@gmail.com>
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Jeremy Kerr <jk@codeconstruct.com.au>
Cc: Matt Johnston <matt@codeconstruct.com.au>, netdev@vger.kernel.org
Subject: Re: [PATCH net 3/6] net: mctp: serial: fix tx state transitions after partial writes
In-Reply-To: <c23be1f79231788352d15393f9d65443e1ad75da.camel@codeconstruct.com.au>
References: <20261216183007.55-4-ndokutovich@gmail.com>
	<c23be1f79231788352d15393f9d65443e1ad75da.camel@codeconstruct.com.au>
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
Content-Transfer-Encoding: 8bit

Hi Jeremy,

Thanks for the review and the Reviewed-by.

> is the STATE_ESCAPE half not restricted to short-tty-write?

Yes.  In the TX state machine, STATE_ESCAPE is only entered from
STATE_DATA when the two-byte [BYTE_ESC, escaped byte] write returns 1
instead of 2, i.e. a short tty write after BYTE_ESC was accepted.  If the
full two-byte write is accepted, txpos is advanced and the state stays
STATE_DATA.

The added else branch handles that partial-write case when payload bytes
remain after the escaped byte: the escaped byte has now been sent, so
the next work item must return to STATE_DATA because escape mode is
over.  Without the else branch txstate stayed STATE_ESCAPE and the next
payload byte was masked with ~0x20 without a leading BYTE_ESC and was
not included in the FCS.  The bug fixed here is specifically the
short-write path.

Regards,
Nikolai
