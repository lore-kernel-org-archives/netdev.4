Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798444268;
	b=EWYcGAs/64wkCozLg2RKioJ3deQn+3NpaoNWbfoOuQTwEoho4FSZDH0b6HjjTdyIbbn0
	 5F/Z72CGtH9mO4BCGAXIAuaWZCOHmiy7ljIHMq+9ITdqHXm1iHSahlybKLdamn3MFHyer
	 qgJBT8ufHjHRM0pNCtvY3nhs//A2W8Es77dkaAWWIeGCQGUmdbK/OFcG+Hx3A8R53Qcu9
	 n+RF8KjvyeiT1itBW8frzum3hkU5T/D2uAx98ThFuaUB1w+UEgCETecv+17FqQ+cSyDgF
	 hmrEYsV3P9SHOeMhxFmg26GRozCyRRQ3bKjsi3m7I4GUhYrC8hQ4+QCj1YheuPJI6sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798444268;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PTF/lZeuSXOKJbnf7anyPLRLzyHPqVkXG9ol2ouU4JY=;
	b=KrgDtWXYg/81FkrDBF7CRDbS8PTvCfDN/MnkV22njHfid6JLowHWbXmyG/FxT43Yi+KY
	 EUCjh1dIyZ4ugqTpRy7tMMY+ASbiZfveTsPB+Kw7tPnzQi4nEb8toR4DmtEeHJr/85Ld2
	 tNOCftk0QJsVRhUhJmhpz5gnIlAWfyIqCRvbsek2EoQnltpdAdUvRXS5j/J4hYZrozz3J
	 VAqvTv9FkqcgkPKaS4pHhjcDtJWyhE3L38YQrnC4UskbB4XWiXMWF63ieRi6J7VLIn/GT
	 VFtD3jAX0WD801t4nTN3z9W8nBisK+M5U+p7gUD5V2/GN29yXlvQ1Q//2D7qQJgO41A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B01ATg8e;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A64E606A31F
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 07:51:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A64E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B01ATg8e
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8f2ca837d99so376617b3a.3
        for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 23:51:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798444268; x=1799049068; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PTF/lZeuSXOKJbnf7anyPLRLzyHPqVkXG9ol2ouU4JY=;
        b=B01ATg8e/+JbRh8IK5VSr25wQCWASiaqueLpq1tlK2oXbjoE3mpkvxnbYlPHVN1fxf
         4REEFkvRpx7Mg0gh+aJ19PRKm9UcjHkT9yeVQ5thq61lPFBeafhMx8Ze2sTqNeL9wn9f
         /OLyP5nuvqHlAeSr8XqGeouph1p64wGTE850ApnuizXrMO5jHqSUU4oVAB+Z+OiewTVN
         ssFTE87Qim0JfEDjGVhV258KSHzU2QmLG4YPYjaz8rfhvRxDM+3IriNZWueylVYwFIlb
         UOWSDQpie4HACltwGTxqOBBDAvb2K0kZbzJ2/JLrdR5WYz8wr3JfInbeb4F3LbPXeWj/
         OlpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798444268; x=1799049068;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PTF/lZeuSXOKJbnf7anyPLRLzyHPqVkXG9ol2ouU4JY=;
        b=owg/77+NhYmOq+IKwxc7oFz3zCK1lUuQ97niueAM2uZcMAOE4PxWhnZqyU5BsrAvHZ
         MwuX52EA5IhHH+4BW7KU0Vb+5tAgtaVuQiKcewonFZQtyg7cUX01UEQ7OXzxodrDXN1d
         QkvB8qUwFkpPMmYASUVOdiEBP0lB6m4cQgH0keAIGhwbBDf+9U1VNUwvH3IKKT7p71UC
         BK/ywTrEoD957I4EslwuoEkyYkRw5twUREsxCvkpzZ8Ud5Bd0Ry4JbqgxJXNfxmjB+sW
         eFwlf3aYFBMJNUl9i4OiaI/TzndQrUsG6X8E0j9uvdhEttzBE1SWAC7hr5vtS2F/urQS
         Npsg==
X-Forwarded-Encrypted: i=1; AL+hErHRiPZalD08rOOVJBPKmABTus0FCIxeTbbQKtjpyGnhduAIDBg3wQcctxHpY5xVabSQ+7lAMu0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEfdPI9ryRJ1RxULJHo91ohng1TVnk36Dk+PgkkaklWI2nuHbae
	toYgFMmp1GxLXrLe0CFzEWcBdFa5bKM5fRtiaTGvNazvOrowE+RqZvjE
X-Gm-Gg: AZFdTZdX4PC/aVfOn4Nrqv2r8QUKIbQb11SbSbTCaEdrJGO92TBJaNtHdPio+UYz45e
	jvnqiQ2IuN/BKcPqqogj00zi17GnFcpBId2AF2u08NV2FmjOKUm0RSJ139vdNwA/rd4amjdrCJM
	5sbXJjCnwj1Q78TVJWuag/ULEhF1SJnm8bpnx1mzEATIOcO7vEiv/i1LbhiEKRILDiw3kT3X9IO
	aZusc3OUJeptzfRS11cPwq4av/CI40jNz503pBDTExUHfMHnWSwywZ7sx04F+AnTXmQKIy/C2Qz
	D+TkqF3SiDIhd6vSF4Phzm63nyseeuO3UKS+jg9SrKA4eb3Oucqrg6jV2RwCCjlEFHCZQUQLeQ9
	vxB+3Ej9OwOwoMQplDz69v8fPN2n4B3rrvzWbK05aoFLSS+IWklxlkSewp+eUViEFXSZrRuGfHy
	Bdr4fU1cZVJbFVku8y5UtU6i6girgkyvoLsFwVDj/GbH4GGQlJTXXAMPMQBtQtfQJiJJO1JsQMs
	PiyAbt/1/WT5nw+A4mr3pT9Jl0So+54iaAbmUDNRtUV8gvCa2QDdsddIsyyor73upbFjNU95tjn
	sNUKvwVoSdGt0DuYq5VPAEFcaBd5O1/ZU/wl7g==
X-Received: by 2002:a17:90a:d153:b0:3bb:aee5:4a4f with SMTP id 98e67ed59e1d1-3bbbaebb14emr11192673a91.9.1798444267876;
        Sun, 27 Dec 2026 23:51:07 -0800 (PST)
Received: from dell ([58.246.183.50])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd176597dsm29067729a91.11.2026.12.27.23.51.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 23:51:07 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: netdev-bot+sinfo@kernel.org
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	intel-wired-lan@lists.osuosl.org,
	netdev@vger.kernel.org
Subject: Re: [PATCH net v2] igc: move MSI fallback into __igc_open() and clear tx_buffer_info
Date: Mon, 28 Dec 2026 15:50:37 +0800
Message-ID: <20261228075037.1968756-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179764851966.382735.3896111902551740399@kernel.org>
References: <20261219024331.2242918-1-0xbeac@gmail.com> <179764851966.382735.3896111902551740399@kernel.org>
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

Hi,

This issue was discovered through static analysis and manual code review
of the ring setup and MSI-X fallback error-unwind paths in
igc_setup_tx_resources(), igc_setup_rx_resources(), igc_request_irq(),
and __igc_open().

As noted under the '---' line, the patch has not been tested on physical
Intel I225/I226 hardware; it was compile-tested with W=1 on x86_64
(0 errors, 0 warnings) and verified in an x86_64 QEMU guest with
CONFIG_KASAN=y via fault injection on igc_setup_{tx,rx}_resources() and
normal setup/free round-trips (10/10 iterations clean). I will include
the discovery details in the commit message if a v3 is needed.

Regards,
Yuansheng
