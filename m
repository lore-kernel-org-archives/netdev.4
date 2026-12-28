Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798427499;
	b=VPSAI9o5DZ+llb7JnzSPqJ4cufa9pw1jP5mGHm2teaeJ18NtlG7d5UmSbHIH5SLQF01l
	 E8UFoocowVDj6/mmF4fzJUb5y2qIad6P9G8+gnYQnpL03iddrRT0v2X1vnqAwkQ2p295Q
	 5c/7Nwwb2Flx0kJbPtwzvwIBq4xbN967BOm1CB3GtUHtLYskxAxUXfSI0X213ENj91Ey1
	 AjU33sCgBpk20NDvoTqd2BDm5YtMQe+g9JS5n76EHQACVFT2FWQbyjwLD+tU89KQkexSX
	 FHoX7pij4eW2fOpIMzwPb5zhJYA4u/CpLcBjft7/Jug2EnEV05QVF6nerVyhqQwrdAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798427499;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=KwQ9iulr8z/YoJTKBPYMYTId8dHcvqZdGRx9rXFJuI4=;
	b=iL3tCw0t3R8CWnWyzrw48T4mvT/8Mzwi8i6T0rlFZLsMDI5Phl6x+TZ2h+59FSWSuVEc
	 3/p45UjJKEyRMxYna2mkahmEk6JOqda2CzT8t/32afYruaybg7FbiRQx+cGBP2QxX+xi7
	 E/xVgpWz8PbOp7/kV9vgk/eoPBHhFhQKxeUBGY57dSlbQZ126821IPvXOhCmS3EpTUQ8l
	 XXq6zqgBPSHHmJGgBw7zMunrUoTTVf8RWebAaDQYojgYKui2V88uoIAJ1QBbCkpFjMyVs
	 aPL9wq42V908ypvDQQIEZvQZMvoKBW7G7tYqebrvWAItdqaft3yPzwYbBXxTC3UPxAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rowland.harvard.edu;
	spf=fail smtp.mailfrom=g.harvard.edu;
	dkim=pass header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=IIgFwuGB;
	arc=none smtp.remote-ip=209.85.222.179
Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com [209.85.222.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A01FC606A684
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 03:11:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A01FC606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rowland.harvard.edu
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=g.harvard.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=IIgFwuGB
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-94c9138f7edso634717285a.1
        for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 19:11:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rowland.harvard.edu; s=google; t=1798427497; x=1799032297; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KwQ9iulr8z/YoJTKBPYMYTId8dHcvqZdGRx9rXFJuI4=;
        b=IIgFwuGBjllecckXIxTrum0PYQAWjngFKvkO896HOtgtFT1LvHPiwUU2jsXR8iWoW5
         8zIw2Jgv4osD77PZKU3wh1be4+LZJcrKsEB13QYKcbh1KDaCc/IoSfVYbPlxzkHZmGQx
         BlfeiWmRKqvt+6nHbZZ49SAs3tw1HZn5XQDrhiFNLbvnMyZl2jDeG6/OTXtPq/5mMNUH
         Kj4/c7r1YybOgOUpy1k2SGZFhVzIBf4pdyuwZREJk0PV0lrnipEZsntgQ8/O/6WmEx7q
         XNP3H7md9cki7JYQa1CtiLnayfOPfqGHB4MhsD+PsH2nF0sqE9XN1eq/4bgDyOE3vtfb
         NdZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798427497; x=1799032297;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KwQ9iulr8z/YoJTKBPYMYTId8dHcvqZdGRx9rXFJuI4=;
        b=bEEIaLwsFVVlFkraOsJtOaJGdmMWu3eHdCP0bFhS0OWiFLtSloX4H7yO3D7BWbmUMJ
         KayG5FurW/IMFVdkMqh0FsgqHlrYXJSuEfJNE8KDmp/tS9a8X4ituJd7USLzYgeyv/D6
         A8kdN3xEHuSBi87DNjxiq504JpGkzWLwpF9uMOefN6t8whdcV82k6zAs9ImD3x2D2mLu
         e9gZ8y/g7e+20WZ7HdO4ejU8MG4j3twNCl/TfZP//4ll/SK944Gj78el6spMuIB9XoP1
         isUGwn7/tlFfol2xVstZYxdia0K47TUM0LKcXBGcS1q9u23YpkehAwPSEsFs+xYxO0NP
         TDZg==
X-Forwarded-Encrypted: i=1; AL+hErGHp11YtfZgiHrGTzytxn+KkEaUxBL2274k+5yaBq6x8ztkKoi/hKNkvFXtu7IIih8EtTK3iAU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGLUhh1R00676QEHv8ZzERFf4tZUgWRkP/sHQji2AXfbE5BNr6l
	i40zo1RZOrlsKPPf2V2AwGKtj4TB978bpIH5SDa5U/4mHJSmiQhrnsGeswk2ls7Hog==
X-Gm-Gg: AZFdTZeJ8peRfqmgmU+Ad7li7ni4R849MOHq1c2Alt9Pxf41WCJgb4ajW9Sm23mMWzo
	RYU56DZYbVdp1IF0vZIJ77BfTijWn1569XyPjlWLK9nCICpbpP3ExwBpFTsf+ll+lcSflcJ3T1H
	EmKpPZiOCyaJ8JmxrodmabIO2f/Vi9cZWFlLvBQAvr7L/RytA1jKglWDIw33o/BzYhTZFvgUcxk
	9aap9AzLm0q509wky+3isF+aUAG1ZMJh5wPflgHzS+3auxj8//441vPv+BtTlVvU+wGBkZBQ8Rh
	takCwXqUF7TJVwZBjqP+SP/Bz3SjngZaN8ayvYtoyY3oWZUyVpBBeHoOJv7Z2A8UXW7DHyGc7hX
	EJypq9fqwhAYEc3F1+3rcH1vFQvYonzgk1CV+B6184Bm6HqAQouAUEFTlZmXGdA4wpo3gGaa3pw
	onqvMQAwgcgZszC6cbLL+V1GQBkvBpd7nfbQ5Ew9XVa4G9Npn8p4GHJVTtSqCIdklOChH6GKBuy
	kLaLwNNCOXteb2sR2RlhcfUF3rUibR9MSkDPMyo2YJnHBSKmaEULEKNuphFJN7R9kcdV8xsCP4v
	XDxS3iHhslbTI8V7KMbHncrn0XqFNX2vaJm9KTVBl2p0xraECHM=
X-Received: by 2002:a05:620a:2a12:b0:94c:b4e5:a911 with SMTP id af79cd13be357-95627842395mr3151530385a.8.1798427497356;
        Sun, 27 Dec 2026 19:11:37 -0800 (PST)
Received: from rowland.harvard.edu ([2601:19b:d00:161a::83b6])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951dfbf101csm2085666685a.32.2026.12.27.19.11.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 19:11:36 -0800 (PST)
Date: Sun, 27 Dec 2026 22:11:33 -0500
From: Alan Stern <stern@rowland.harvard.edu>
To: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: "Paul E. McKenney" <paulmck@kernel.org>, rcu@vger.kernel.org,
	linux-kernel@vger.kernel.org, Andrea Parri <parri.andrea@gmail.com>,
	Will Deacon <will@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Boqun Feng <boqun@kernel.org>, Nicholas Piggin <npiggin@gmail.com>,
	David Howells <dhowells@redhat.com>,
	Jade Alglave <j.alglave@ucl.ac.uk>,
	Luc Maranget <luc.maranget@inria.fr>, lkmm@lists.linux.dev,
	Catalin Marinas <catalin.marinas@arm.com>,
	Mark Rutland <mark.rutland@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	"James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>,
	Helge Deller <deller@gmx.de>, linux-parisc@vger.kernel.org,
	linux-arch@vger.kernel.org,
	Frederic Weisbecker <frederic@kernel.org>,
	Neeraj Upadhyay <neeraj.upadhyay@kernel.org>,
	Joel Fernandes <joelagnelf@nvidia.com>,
	Josh Triplett <josh@joshtriplett.org>,
	Uladzislau Rezki <urezki@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Lai Jiangshan <jiangshanlai@gmail.com>,
	Zqiang <qiang.zhang@linux.dev>, netdev@vger.kernel.org,
	Arnd Bergmann <arnd@arndb.de>,
	Christian Brauner <brauner@kernel.org>,
	Akira Yokosawa <akiyks@gmail.com>,
	Daniel Lustig <dlustig@nvidia.com>
Subject: Re: [RFC PATCH 0/4] rcu: Order initialization before the stores
 after rcu_assign_pointer()
Message-ID: <33e532e7-3c75-4fc9-b5e3-b42369321419@rowland.harvard.edu>
References: <cover.1798403086.git.mathieu.desnoyers@efficios.com>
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
In-Reply-To: <cover.1798403086.git.mathieu.desnoyers@efficios.com>

On Sun, Dec 27, 2026 at 03:32:22PM -0500, Mathieu Desnoyers wrote:
> On arm64 and parisc, the memory model allows an RCU reader to see an object
> before its initialization. The reader would then follow an invalid pointer,
> and could crash the kernel.
> 
> This needs an updater which does two steps in the same critical section:
> 
> - it publishes an object with rcu_assign_pointer(),
> - it then stores a pointer to this object in another place, without
>   rcu_assign_pointer().
> 
> rcu_assign_pointer() orders the initialization of the object before its own
> store, but not before this later store. These updaters do the two steps:
> 
> - RCU lists, when an entry is added and the entry before it is then
>   deleted: sctp, nf_tables, mac80211 and TCP congestion control.
> - RCU lists which are also read backward. list_add_rcu() alone does both
>   steps, for ->next and then for ->prev: the namespace tree.
> - rbtrees, when the insertion does a rotation: xfrm and nexthop.
> 
> Only the list users in networking and most users of the rbtree were
> checked. Other code can have the same problem.

It seems that things like list deletion have other problems in addition 
to this one (although this is a particularly bad manifestation).

For example, suppose you have an RCU-protected list containing A, B, C, 
D, and E, and you do:

	list_del_rcu(D);
	list_del_rcu(B);

Naively, it would be logical to assume that a reader traversing the list 
could encounter A, B, C, E but would never encounter A, C, D, E.  But 
the unordered stores used by list_del_rcu() do not guarantee this.

Maybe a better solution would be just to use store-releases in 
list_del_rcu() and related routines.  What do you think?

Alan Stern
