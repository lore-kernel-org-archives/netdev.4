Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796626624;
	b=l2DlhIJJTTiCUHFybTTjHHgEhdugIpX86MI5uf/pQmOyxn8Qt2XGyVLSAc+XQAwZWnGz
	 LssPBDCdwZi64aSFPrknZjCM9BKlRriL4FN88NywjbAKLS0m1hPO/8S/GRAZUlbzytuWU
	 6SElTnCO7czYpocpmijSMis4K/qpKiFd/SLqvbxY2A7bTU5/nPY9KSAqcf9PRZsZtgUOZ
	 HNqHZa1BFXB7l/VbEqZrEn+7QV8nGJ3VLnO4hhlGXESmv0PWle/5gNZo2P+TfPH3t7YQK
	 kEhR8ZjzPchbgPSNIxPPv7P9VXrXwTjRg864VvAC84lOQesI7XPgOKcIgu8hcSMyLSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796626624;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=+ZCZmDKgNWL+5fpknzBZa8+SpkqsOPV/H8RIX9qbqAA=;
	b=ZKzlx3l/lX7Yj4LKarvF+Z3jjABpNnSN8KwKqjYeLnLkhoiF0EjhWx80VW6x56UaWB0a
	 COpSRzKuwNlGvRF/bzlaWjFQ1S0b6tyT1e8Kozc+h29LEnwCHW8bJUkkZlNkB0FoekKC4
	 k7B5ejC/UwZsgXvhq6yBzxeUAO+riq5kiwcEv3tpw7ssYF6oYuIxFk0OGZ2GteltbWrRx
	 +5RaLWvm8v3lxnwxXQsRxatPzPPVm3w961GYYy9tdXtlKe2VTwZaaBvRMhWDcYZ0ChDlf
	 B/Z/pPWPja5bUPAYEEiv3EoyhsuTlg85utm6yIMcrSHmx03XjmjgRKdveWWRdCIWJEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kFEmRJMO;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21AB9606A31F
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 06:57:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21AB9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kFEmRJMO
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-33fb4680717so2875727eec.1
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 22:57:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796626623; x=1797231423; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+ZCZmDKgNWL+5fpknzBZa8+SpkqsOPV/H8RIX9qbqAA=;
        b=kFEmRJMO3hZCCz42SigT/gEEw3v4b3YjUuW7zY4dXD7z8wyUaOCLgH5zvqQT8HExz2
         LXmpp3Wt5i23j3q72uW4LprEEX2b9IkwHxendY3OxKWmNJswTluzCstt3LVqRuv68qhp
         SDQ3VpiV+svLuAK+eYDCxWeMS4fJUZJZtjE06BC0HPoR8WW79rYmKTpO+pqFpfxVLtSx
         YnG17ulmhxMmALDzsgmCMzZ+rqtXwlWDLQpk0VVzfQBWk8kQXq49IwzRGrkzgBjN6L4b
         rCwM7Un2fPWK2FnaLhn+GZR3cge++u5li1ZMtLveqkacV+qinQZ+rd0Gm8BCSvVRxy53
         mF3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796626623; x=1797231423;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+ZCZmDKgNWL+5fpknzBZa8+SpkqsOPV/H8RIX9qbqAA=;
        b=FzmTOpCmlP3zlLLc7+wF/EIiV7RUupwHjWfBuJYNv1vHK1qAcZLSyAG5raClZ2lm4N
         uu3pICJMqE1fS1MrcwxTwR5Hgl6jpS9bX5JGjYBeazD+GnCqiaEntXGniRIUBZ+Z+p6X
         eVquPa9lZZPu1nbGurxokkwm2BZUYxMTBm+nBZn2VD31Lt6Xzg5Bxtt0M8pyYDHC0kyl
         6GSzX7oUWf19Eehzb07qrO3dasD8AC+Icrne3BPy0fPw5Dd0r06L7e7g+Tnx7z746GuK
         JAEYMBzIaKLx5GTF49+WJUt5Z6sWAXvmYLgGSVRFI+JyUQIB4cF0TzY7/o5QNi5RxeTW
         ubXw==
X-Gm-Message-State: AB4q+uH02RwfP5ZwevNAbJ3y+vMq93TN9ic1LpgTH+GDqVdowXcv9Gpa
	MEX9Nnk/sNrXrPMyUl65FwL5jFlB5iqO4tqL6spUETwZ2QSb7eRf0uQf
X-Gm-Gg: AZFdTZfxjYvfaWkUHKTCQMAtNQfIJK5AkasNw9iaVI57gsZ4RBjBIlrtKaZuioNERJw
	/pqSHKjIy4pNYklZi9bMEsTvZlHrhrh+xYaqAhhzAaFkphbv/o79T8nsfM5V/ppzguGiVah/t3L
	I6HGmQdRwcoMn8Wl52Qy7rHC0dx6un0xw92SvX0BmH3J+hsoKmvPPdP1D0gFdPt3N9gYX53rMIz
	u/PS/SsnE275XSovHnt+wUEKQHM9wJp/1JiZslXyM5Z6b0TyaFV2GRV7YWEDkUa0S7QC4TevgNs
	BBoBHhfcHhBYme248rHLxXhQmfwwmy/xedNE+AKY73XVXgZP7F6/hCotTo8HW1WG00AWdsqypoe
	eN7k1SxZc9aEauUlAY7VtNkpM5UNDlg+wEKibvj+7LaHAAVHyETQiOLGoSC3g/nrLhRWxogXSY4
	zGTHZ11NgjkNzBNeDTxHGsN88V03vw+YVyoKzEC4SMmmOvah4yQKPSp1ij1GRvUZHoH6vki3Xmd
	svu0zLUzqE6LzJH6QZrcHAAgCRAGtXl+ikT6PFX+zcLbTk6vEFoZWZETpvYfuz9EUa0PHRYiAER
	KY8tNIEV/3Dgqv+2Te7fw7oupxLDsoPlD+IGA/+NJW/oUxPEyAkLt9S8PBP9vSOV6vgrF8NWkdB
	qPq2YcU7RbBwZdia+vpN3Qci0TOR/jKQz94K3Ho5zjfjkT0cxyq7zKZkptPvwGEQ48K/0cpFbDF
	MklJJKeHDFxcepmaAqAw==
X-Received: by 2002:a05:7300:8d:b0:376:5b99:a816 with SMTP id 5a478bee46e88-38751fc5b63mr10081143eec.3.1796626623133;
        Sun, 06 Dec 2026 22:57:03 -0800 (PST)
Received: from Mac.net (198-27-228-154.fiber.dynamic.sonic.net. [198.27.228.154])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38752211137sm40699120eec.23.2026.12.06.22.57.01
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 22:57:02 -0800 (PST)
From: Ahmad Byagowi <ahmadexp@gmail.com>
To: netdev-bot+sinfo@kernel.org
Cc: netdev@vger.kernel.org,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	richardcochran@gmail.com,
	rmk+kernel@armlinux.org.uk,
	vadim.fedorenko@linux.dev,
	vladimir.oltean@nxp.com
Subject: Re: [PATCH net v7 0/2] ptp: serialize requests and stop active EXTTS
Date: Sun,  6 Dec 2026 22:57:01 -0800
Message-ID: <20261206-timecard-core-validation-reply-ahmadexp@gmail.com>
In-Reply-To: <179580748014.3294.48327702061857218@kernel.org>
References: <20261127-timecard-core-v7-0-ahmadexp@gmail.com> <179580748014.3294.48327702061857218@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  - Whether the issue was actually triggered, or is only theoretical

The issues were identified during callback and teardown review. I did
not observe a failure on a physical Time Card or switch, and there
is no hardware stack trace to report. The effects were reproduced in
local tests with controlled scheduling and modeled register and IRQ
operations:

1. Sysfs locking: holding pincfg_mux blocks the enable callbacks with
   the fix. Omitting the lock on each of the three sysfs paths made
   the callback run while the test held the mutex. The harness also
   checks callback errors, permission failures and interruption.

2. EXTTS teardown: an unassigned enabled channel is stopped after
   userspace operations drain, and idle unassigned channels are left
   alone. Reinstating the blanket disable failed the idle-channel
   assertion. Skipping the last tracked channel left it armed.

Both source-derived harnesses passed 100 runs each against v7. Nine
out-of-tree KUnit cases also passed in QEMU with KASAN, lockdep and
DEBUG_ATOMIC_SLEEP. Those tests exercise the real PHC unregister
path and sysfs handlers with a test clock and modeled callbacks.
No kernel or driver was installed on physical hardware for this run.

Thanks,
Ahmad
