Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797467540;
	b=nGPr1zuMc/50prJMqqLmZzNK5blx2QckZxqiuKvfZ0eZueLuifVsEfejrRDNF5CZAR8N
	 7Omh5g0N43fTOTS7nVLeJKsmwuwusMdsYiDUvSdYENqP8THU+2PmWBy+1skWpqy/znQ87
	 sYGANy37hP35wtp6pSSNr5dG/2+lhTfPXmL/9m81a0WiObsWCEWqqjQ1855+9RKaveFln
	 sAuxR1uXPBAKJ83HJLDFrsAzdyx5Od0QOGioC7DP9w7/cjXEwH54za22MYWfj2Kq4Pnf4
	 0dKQkE77kn+6KGvdMrAwSgwktIiPdmmKouiUJnqXl1BKKKlgJUquFLDZmQWOEf+iXpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797467540;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=KyUw2Wk+fycnToUyW51U3gVsis/l9bey2+BtwT0yKBg=;
	b=L2c26QDiNF3OsctlcATNqdtN1nwpSv3/4ygAJJs+NnRRTjoYwfzjeccUCjNQ/Mp2s0QA
	 rS4xPM8Vtdb2V5H6I7O3wcaIPXwJ2y6KQqAObXf3AWh0OaZtL1nkPHoxTdj6XwPy7og0E
	 azPr7QTsvP3ovrii6b3b1yy78r1IY1mK2/rMVkat/qDBYJKKNRla0KxlOlMhYzhco8YRn
	 JzETG0g6osSU1lXwmiuMxF0G3MghQAn8vpQY54VhTrwdMOZb4jeV0vdP22IV1CNBgoThr
	 1sAavvhQISc+We20TZ1hL/aN/wlXttVTpPg8x+ob80egGOuwjAxjXoGtvRg7w/EEMCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=blzm7CEA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6198B606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 00:32:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=blzm7CEA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 92A611F00936;
	Thu, 17 Dec 2026 00:32:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797467540;
	bh=KyUw2Wk+fycnToUyW51U3gVsis/l9bey2+BtwT0yKBg=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=blzm7CEAHLxqzkbnbFt400v3LvAf0thGVcJ037YBTVcnQJNbtvtLkKrxRzVw5Fl4Y
	 dpI4e8sKPXYlh6zJBvZmO6CHsLYBC/rFxffyw3RC9WysfFjj7hci1AvrcvqjyJSWD6
	 iFDpxPBVtUaaF3X27ke25LJq32UUrpc7gXprj0OVl0vI+ctln5kfWFySu0EZW+9Og4
	 vEcApMVPXKswemZIU4PLjvCAvwydFiDUk9foqqxJw5O/nmfd0SoZ1l2quwUtVwlbPe
	 Q+9xTQSOOY0aRhcrZZA6HBHJ9nnoxboEUeEJIS8Yj5w43crKMek4oJK4iaY9JnANRI
	 K/LXHAn9dY8Ng==
Date: Wed, 16 Dec 2026 16:32:19 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Tony Nguyen <anthony.l.nguyen@intel.com>
Cc: davem@davemloft.net, pabeni@redhat.com, edumazet@kernel.org,
 andrew+netdev@lunn.ch, willemb@google.com, netdev@vger.kernel.org,
 przemyslaw.kitszel@intel.com, jacob.e.keller@intel.com,
 emil.s.tantilov@intel.com, dima.ruinskiy@intel.com,
 aleksander.lobakin@intel.com, maciej.fijalkowski@intel.com,
 poros@redhat.com, adrian.pielech@intel.com
Subject: Re: [PATCH net 0/6] MAINTAINERS updates for Intel ethernet drivers
Message-ID: <20261216163219.7ba24555@kernel.org>
In-Reply-To: <20261210223652.891049-1-anthony.l.nguyen@intel.com>
References: <20261210223652.891049-1-anthony.l.nguyen@intel.com>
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

On Thu, 10 Dec 2026 14:36:45 -0800 Tony Nguyen wrote:
> A collection of miscellaneous updates to the MAINTAINERS file for
> Intel ethernet drivers. Add Jake as a maintainer, add additional
> reviewers, and split out entries as needed. Update the status of
> drivers participating in netdev CI and update the Patchwork link.

Thanks a lot for the split, long overdue IMHO :)

One clarifying question since you now have both Ms and Rs -
do you intend an ack from an R: to be sufficient for netdev
maintainers to take the patch directly? Or should we wait 
for M?
