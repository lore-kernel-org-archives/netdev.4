Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798272615;
	b=Wh8ZBsX6jH9u9bQiQjFL9hfscLANrHS7z3r3wrecBIv+mf/wZOntZExlNp2ieedb5ZyY
	 nRCTMQLFd+zKAjLTeolOSZp3EQjGh0IKUJKbLOPHrLNI5Cl1PwEtYsb7sJTGXr4AhmMNO
	 Z+rV8GDIZh9K8AlYPh4OFDJIQoJC5g1UfkkB5vHYUL8VOCbZZrQavnfCotZWchtlCpJsW
	 IZ/lMDlA302VfF9A2YQFK+k/ij8DTreMF0C4OXa5irs7UxClCaKUx2MN+d0prC18vUz8D
	 DWDSa25wTCO0AZ6EdZJd5t/4sN4nGlKbu5d4tZs/74lEXVrSCiyrbsMyel8E1QKBBCQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798272615;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=DrU6YxWBNsv9+8MXB0FQ9by5/A8rzZ7PsjcTdQG49ME=;
	b=PMSBnsqQnQzhOzqDrqYzUmA6qTEgZthEUNXfTKqpQsG0Whu/LtYep2acAPuWbhle0jF3
	 JrCtKNuQMOFuSwVNjI848ziY8aUERgI0SA3kpNvwejVt+esB6MtpBqJUyyRCdJlOvIvHA
	 GDwPcST77o96+TLWFfcSs14L0A10BXMaTZ0qnsWgfUmKdbQug4VMVUKHdkqUNtxcnfOm+
	 t3SYtcaU6sNQCHEGAEtjdJAmKgkrVu3hqnjwbTC3aHJ4T7p7psvvw03QqAh2S2/p99/TX
	 wX0+94zaRj0Iba2eTyQU1G+8rkJ/H6ez33U7ESajdzFS2N0O2rRXf1/Hw4mn0deGU8A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ewYmvDfB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.46
Received: from mail-yx1-f46.google.com (mail-yx1-f46.google.com [74.125.224.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93E66606A31A
	for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 08:10:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93E66606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ewYmvDfB
Received: by mail-yx1-f46.google.com with SMTP id 956f58d0204a3-68081eb31cfso2921825d50.0
        for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 00:10:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798272614; cv=none;
        d=google.com; s=arc-20260327;
        b=hCUK/Tr8+CucblfIzGuUbO9EN9Q9fKlHlyjmtiRD2CGG+l5fCTdUzjOf1Dp0CnAImL
         ZDOMRGgO4o5+ERgl2HeIca6QRpTs/2Q0TYwVdb01eKulvxTHZn/uOiaBbUGRKpgGT4bE
         q6SfSkNcDT0bQ5WIfNr7clNDs2LPXrVeaeQ61E6HIVGj6bneQDc9uJjqXCuohhsNTVhB
         Y0Wvc5z9ujTocPWGsv7cvvUa8LbZzFf1NADUMpf65ucb2dVH54T6JqpA8+FQO+8RhhbV
         /LeuQYcAlo5QdBUw5xfu+zoi0hnzAQdUvRJQd37eGAEyoQ89ZkmyH8hSq6OB7imuQ9UP
         HUfg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=DrU6YxWBNsv9+8MXB0FQ9by5/A8rzZ7PsjcTdQG49ME=;
        fh=aDUZZ9N6NPmO6DMPx8G1ADwl9DVnQFUvUJ2oivftvxg=;
        b=Bs4QU3QBgA8pd/9a+zhHYfhMEqWqH71XgDfW4bxYQMMoCXr/XRzf/VBQW5ppuV8P+/
         CeoSdxr5W4Ulg9vuUXfyCxYcThJs1QEykVLNITiSkMagHxew/JHesaaaugrqOem+N44I
         W2/x4D393pYNJOhyrM5Pyq4x6DhJy5iFZO5n0+0OssWphqHKoIcXou7dsDZ94j/dsZkt
         rsf04RqhR3O1BFH6lGaYIZ1BiqYmV7qsI+33uZ72+BwZHmL2d2haZflnLuoaTyr7d7KA
         3GBMBmCRkMVtuBpdSBESwAaEW3urORsyT4EV3nuc5JspUvaB8ZQVhrmC4v9A9DspzGFh
         bbqQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798272614; x=1798877414; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=DrU6YxWBNsv9+8MXB0FQ9by5/A8rzZ7PsjcTdQG49ME=;
        b=ewYmvDfBjx2HJ/JlIgJwQUzClm4BdCLqfwGSMFVt12Zgoah05Q1f4/VTnC1eKYVUEE
         cR3JktmEsZKA2VtDD2z3E/r+xpu2JZl95OIityMWyFXHfcoF0SlHh3VFSxO0hz2IVCrd
         Tvzfx8VMvmwnv2sumbZutLADKCPK4We+rL6MY33fvUIjovtxF/wzCgRAFT/6E3v1XzZL
         BKxJWnteKxw74oAQOqACqaKbOqyfK6hTdTkA0F1Cwfc6uwqvctAofEA//DJQV9v03JTT
         hd5XDLTus8Y3klz8YbvDbXSkKm11nrwaU4Z/wUuQHntFnPyjGpj9B254FlGq1mFHjIZJ
         ZWDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798272614; x=1798877414;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DrU6YxWBNsv9+8MXB0FQ9by5/A8rzZ7PsjcTdQG49ME=;
        b=wkqX2p+xR/jk9o0zT+G13ht1OBaHVutJE0yyC2pPK03wu4D8WIGotoM2hotBFjU3tI
         w6VNCYWryvPN3FEQS5KCLxJwvEj17XcW0WrSZEu16gUJGtvjw+5RRNQZuMVdujSdR9tG
         7jHBspsST8LtMqlFu7sUAn4QuuLUBeLCBtuIzrxU4VmvVKMXGf9Hhg9+v8wTfqX3yTtO
         pZM1CsTHY9nNNCYPMlrQiFVv4qyUAXMElXNc9oLJ0SYIyia5RczCdpjyanvuq7tTAHfn
         hQzbhuDeQ+oQODM7ClKvUUiapzBi8RVPul2jCN1aTNv/wKgKARD4Q4Ug29gBXnctDtAC
         zvtw==
X-Gm-Message-State: AB4q+uFceT7A9hFjZ1Sm5jzVmEECxCYJoNuJZqzv/53bScAbVnVXw6yH
	o7MfeGfpaUvvpUeulD13soulhCpnf7G98hvzPW8Riq+DfL58N+4yz2Gv8HGFLc3ltXEmnO8KCco
	dmkJtJR35rWOnkMCSW8tuXLfGUzneNLT9nlmhz38=
X-Gm-Gg: AZFdTZcZRfJMcXlzlyMWad9ulLLleGdl7mdqedzQxu7waoSLkhGqQKv+019Po7QoCxv
	QDZtEF3a0QDxT+ZwXu6VbTdyipQkFjyrdEB01RytJvnT5vMi2GdmezKNRs4Z0EEuHVwHK2xNXNP
	W6uXKIVYrkiIgrzx6O9eSJeYjok05bpFLJJaBle3bgyHovxMpYGzXeY9oNRxqsQZZsyYveo7d4q
	kVbaMNRVPEH5ou+IMwCBEZFsbjxtQRzINLfJD5QX3Fz7l1bu3hY0Cg6Td/asR69x0yDB9fJ9AUe
	PLSiOc/CY6PxETg7/GN99pRCadL2IQd6WF9GJ89MCJVOPg/LUXnaT79SZugW/Xyx2QcD51YU9l2
	5ZPTLzYJlqROZxI/KBN7/Dcf+PjBDSeFRx9CwFQU6kbJrZeznWRLD17n3BSV6if70NX6DPzCZVL
	Wuh3O06JxdaIF15wk=
X-Received: by 2002:a05:690e:169b:b0:679:b5ef:a0e4 with SMTP id
 956f58d0204a3-6820eba8de0mr3570328d50.100.1798272613708; Sat, 26 Dec 2026
 00:10:13 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Ioannis Barkas <jnyb.de@gmail.com>
Date: Sat, 26 Dec 2026 10:10:06 +0200
X-Gm-Features: Aa3M54prRIU7Txxzz1cjcV2awquYicytJWZCPSPjJwTxzcqLiUFuWzkqiTupBnM
Message-ID: <CADUzMVasFDJQcMxy86j+0aZD5yXjR0i=Jnk-575bToQBPM0JOw@mail.gmail.com>
Subject: [RFC]New driver for Intel PRO/100 Intelligent Server Adapters
To: netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi all, happy holidays!

I have prepared a new driver for the Intel PRO/100 Intelligent Server
Adapters called e100s. It supports NAPI, ethtool (link settings,
statistics, EEPROM and register dump, self-test, LED identify, ring
parameters, coalescing) and firmware loading through
request_firmware(). Before sending patches, I would like to know
whether it is welcomed in the tree or should stay out of tree. Those
cards never worked in Linux!

Cards:
660114-00* & 687231-00* (PCI 8086:5201 NIC function, 8086:5200 bridge
function). Cards use i960 RP/RD I/O processor (RD 66 on most boards,
RP 33 on some) with 82557 and Intel or National PHY behind it. Host
talks to i960 firmware through the messaging unit, not directly to
82557. Stock e100 driver cannot drive it and fails badly since 82557
is not even visible.

Driver:
Close to 7k lines in drivers/net/ethernet/intel/e100s/ (10 source
files for this card). Tested on kernel 6.12, 6.17, 7.0, 7.3 at 64 bit
PCs and 32 bit PCs. I plan to send patches against net-next.

Firmware:
Card and driver needs Intel's i960 firmware (v2.26), file E100S960.IMA
from 100vw2km.zip Win driver. It is Intel's file, I cannot
redistribute it and it is not currently in linux-firmware, so the
driver only loads it from /lib/firmware if the user supplies it. No
firmware or Intel documents are included in driver patches.

Hardware:
I own 660114-00* & 687231-00* cards and tests give me > 90Mb wire
speed on 100Mb line.

Maintenance:
I am willing to maintain driver if it gets accepted mainline.

Questions:
1. Would such a driver be welcomed in drivers/net/ethernet/intel when
the firmware cannot be shipped with it (users supply it in
/lib/firmware)?
2. If yes, should I send it as one RFC series (driver,
Kconfig/Makefile, MAINTAINERS entry, version bump last)?
3. Is there an Intel contact who could submit this firmware to
linux-firmware so that redistribution is allowed? Without it, users
must supply the files themselves. The files are:
   - PRO/100 Intelligent Server (PILA8480): E100S960.IMA (needed by this driver)
   - PRO/100 Smart (PILA8485): E100SNT.IMA (needed by Smart support,
which I plan to add later. E100S.IMA is the DOS version)

Thanks,
Ioannis
