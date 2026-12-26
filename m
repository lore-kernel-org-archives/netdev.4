Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798309567;
	b=JZPptL+pKSDlENyrK/9Jb+YrtE0pShJ3bA9K6nb5FCYjb4F8A9HWmOUMWjkApLYVF66W
	 xaKVWC/d8yBzJp6ynOcVJravvIOzLesoi7smvRbZ31wpaZ1yoLjPwIsb0YfCV1xH/JsOg
	 WSFyWUX4leqNbpVQ1bu5gY1ci8Qgk1xW8u9u0wltshhZOUG7nRnq60PVQfyDHxtZcVE1H
	 H8zXtp/M8q8i0bgubFvmgVO3Ze7wqzU2MwHHuOXv5yj+B3RDfaY/cJQ0PiWVz7jWJYzgV
	 nwtK+ADo0HK8EbXkYtZdgCYPV21woL1n1WjReH9x4IM8V3b0PiHkyvmRvQjqRC5/uZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798309567;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=QG7CfYfZGcwTRl3HIlsQFQVvs51vxlqTGnUvOLjWrkg=;
	b=mv9kGl4FIgJTP53NByFyKR92zDXthG6uhKgnYVr9d2/3UBOCWAfi5mYikHuslNsdSNnT
	 +sH6BTiWusbVrliNLnQ6UungKKcsvfseSuGaDbjISKdiXQxIl7b8tzpCG3kalqqCAtNa3
	 +XAC3lsK66ZRoEOx82dxGfvQCeH+OsZRf8PfmkqzuSvc4xjCjiTMlEpMOncM+ynBsKBdX
	 lcAU7MwmiqmXplNXsJknyLx5sG2+vg5O1ag94XheldKu9dC71zqKx2m8as5gICdm+FzAV
	 K6mv6a6aALEfHVER1EVDbY3dmv1iNCaNS76rLxoDJkriXzzx4upCUSL0BcQK2LRixTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N9QlkMzn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 887E3606A31A
	for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 18:26:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N9QlkMzn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C18F1F000D9;
	Sat, 26 Dec 2026 18:26:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798309567;
	bh=QG7CfYfZGcwTRl3HIlsQFQVvs51vxlqTGnUvOLjWrkg=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=N9QlkMzngj5XQZMzrrjTzHQz2OEesdDISAE1pWqHuoxaGeTPXThSXmhY8w8w0qho9
	 J7vAVF+6vo0INMRWaKPbOg73AtcQr2pZV3WFVfZ/a2lVAR6maB82WdfjmY70caBGcr
	 EyHCy9bGXMLRV/DfUXZDVslxZ5HPS7sbPDsWm+B6t2Yd3zWOjuptNznG4rqOR9E1F3
	 3rxkqfVwdJo5TesKhzrlqyYKhSOKA3IqduGS2h0rEvxIae8Tece7RbkO77bw+PPCfb
	 ZNWjyr1+70/udyHpTXS6AuDXEs242rfvQSRZEntI6K/xNsI2fRX5mV2zKmEaujv6eF
	 PijqmZleM1PhQ==
Date: Sat, 26 Dec 2026 10:26:06 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Ioannis Barkas <jnyb.de@gmail.com>
Cc: Andrew Lunn <andrew@lunn.ch>, netdev@vger.kernel.org
Subject: Re: [RFC]New driver for Intel PRO/100 Intelligent Server Adapters
Message-ID: <20261226102606.64327a40@kernel.org>
In-Reply-To: <CADUzMVatL04us=thoOmV9A4brb4F3Y0XAgbukY3K=FYncdUnSQ@mail.gmail.com>
References: <CADUzMVasFDJQcMxy86j+0aZD5yXjR0i=Jnk-575bToQBPM0JOw@mail.gmail.com>
	<178c63b4-99ec-4c80-910d-a1a5fbb63e30@lunn.ch>
	<CADUzMVatL04us=thoOmV9A4brb4F3Y0XAgbukY3K=FYncdUnSQ@mail.gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Sat, 26 Dec 2026 14:26:17 +0200 Ioannis Barkas wrote:
> > On Sat, Dec 26, 2026 at 10:10:06AM +0200, Ioannis Barkas wrote:  
> > > I have prepared a new driver for the Intel PRO/100 Intelligent Server
> > > Adapters called e100s.  
> >
> > What is the history of this device? Given all the AI script kiddie
> > patches we get, we don't really want to increase the attack surface
> > area, unless there is a legitimate use case for these devices.  
> 
> The story is that those awesome cards never worked in Linux. Only in
> Netware, Unixware, Win 2K & NT3.x. Hopefully a gap will close with
> this driver.

We appreciate your offer to maintain this (AI generated, presumably)
driver, but since we don't know you, we will still have to double
check everything. IMO the burden of checking outweighs the benefits 
of accepting a driver with 0 real life users.
